"""RDKit + NetworkX chemoinformatics & pharmacology verification sandbox for Engine B."""

from __future__ import annotations

import uuid
from typing import Any

import networkx as nx
from rdkit import Chem
from rdkit.Chem import QED, Crippen, Descriptors, rdMolDescriptors

from schemas.pharmacology import ProtocolGraph
from schemas.provenance import VerifierArtifact, VerifierKind, VerifierStatus, sha256_canonical
from verifiers.chemo.connectors import IMPPATConnector, StringPPIConnector
from verifiers.chemo.medchem import summarize_formulation_medchem

# SMARTS patterns for carboxylate esters, carboxylic acids, methyl ethers, hydroxyls, glycosidic acetals, & thioglycoside/isothiocyanate transforms
_ESTER_SMARTS = Chem.MolFromSmarts("[#6][CX3](=O)[OX2H0][#6]")
_CARBOXYL_SMARTS = Chem.MolFromSmarts("[CX3](=O)[OX2H1]")
_METHOXY_SMARTS = Chem.MolFromSmarts("[OX2]([CH3])[#6]")
_HYDROXYL_SMARTS = Chem.MolFromSmarts("[OX2H1][#6]")
_ACETAL_SMARTS = Chem.MolFromSmarts("[CX4;!$(C=O)]([OX2])[OX2]")
_THIOGLYCOSIDE_SMARTS = Chem.MolFromSmarts("[CX4;!$(C=O)]([SX2])[OX2]")
_ISOTHIOCYANATE_SMARTS = Chem.MolFromSmarts("[NX2]=[CX2]=[SX1]")


class ChemoVerifier:
    """Verifies phytochemical structures, Śodhana detoxification transforms, and uncertainty-weighted PPI networks."""

    def __init__(
        self,
        imppat: IMPPATConnector | None = None,
        string_ppi: StringPPIConnector | None = None,
    ) -> None:
        self.imppat = imppat or IMPPATConnector()
        self.string_ppi = string_ppi or StringPPIConnector()

    def analyze_molecule(self, name: str, smiles: str) -> dict[str, Any]:
        """Parse a SMILES string with RDKit and compute physicochemical & drug-likeness descriptors."""
        mol = Chem.MolFromSmiles(smiles)
        if mol is None:
            raise ValueError(f"Invalid SMILES for molecule '{name}': {smiles}")

        mw = float(Descriptors.MolWt(mol))  # type: ignore[attr-defined]
        logp = float(Crippen.MolLogP(mol))  # type: ignore[attr-defined]
        tpsa = float(rdMolDescriptors.CalcTPSA(mol))
        hbd = int(rdMolDescriptors.CalcNumHBD(mol))
        hba = int(rdMolDescriptors.CalcNumHBA(mol))
        rot_bonds = int(rdMolDescriptors.CalcNumRotatableBonds(mol))
        ring_count = int(mol.GetRingInfo().NumRings())
        qed_score = float(QED.qed(mol))
        ester_matches = mol.GetSubstructMatches(_ESTER_SMARTS) if _ESTER_SMARTS else ()
        carboxyl_matches = mol.GetSubstructMatches(_CARBOXYL_SMARTS) if _CARBOXYL_SMARTS else ()
        methoxy_matches = mol.GetSubstructMatches(_METHOXY_SMARTS) if _METHOXY_SMARTS else ()
        hydroxyl_matches = mol.GetSubstructMatches(_HYDROXYL_SMARTS) if _HYDROXYL_SMARTS else ()
        acetal_matches = mol.GetSubstructMatches(_ACETAL_SMARTS) if _ACETAL_SMARTS else ()
        thioglycoside_matches = (
            mol.GetSubstructMatches(_THIOGLYCOSIDE_SMARTS) if _THIOGLYCOSIDE_SMARTS else ()
        )
        isothiocyanate_matches = (
            mol.GetSubstructMatches(_ISOTHIOCYANATE_SMARTS) if _ISOTHIOCYANATE_SMARTS else ()
        )

        lipinski_violations = sum(
            [mw > 500.0, logp > 5.0, hbd > 5, hba > 10]
        )
        return {
            "name": name,
            "canonical_smiles": Chem.MolToSmiles(mol, canonical=True),
            "formula": rdMolDescriptors.CalcMolFormula(mol),
            "molecular_weight": round(mw, 3),
            "clogp": round(logp, 3),
            "tpsa": round(tpsa, 3),
            "hbd": hbd,
            "hba": hba,
            "rotatable_bonds": rot_bonds,
            "ring_count": ring_count,
            "qed": round(qed_score, 4),
            "lipinski_violations": lipinski_violations,
            "ester_group_count": len(ester_matches),
            "carboxyl_group_count": len(carboxyl_matches),
            "methoxy_group_count": len(methoxy_matches),
            "hydroxyl_group_count": len(hydroxyl_matches),
            "acetal_group_count": len(acetal_matches),
            "thioglycoside_group_count": len(thioglycoside_matches),
            "isothiocyanate_group_count": len(isothiocyanate_matches),
        }

    def verify_shodhana_hydrolysis(
        self,
        *,
        parent_name: str,
        parent_smiles: str,
        product_name: str,
        product_smiles: str,
    ) -> VerifierArtifact:
        """Verify chemically that a Śodhana/Saṃskāra product reflects de-esterification, decarboxylation, enol-ether O-demethylation, glycosidic/lignan acetal cleavage, thermal ether ring-opening isomerization, or thioglycoside myrosinase isothiocyanate activation."""
        input_payload = {
            "parent_name": parent_name,
            "parent_smiles": parent_smiles,
            "product_name": product_name,
            "product_smiles": product_smiles,
        }
        input_hash = sha256_canonical(input_payload)
        artifact_id = f"chemo-shodhana-{uuid.uuid4().hex[:10]}"

        try:
            parent_desc = self.analyze_molecule(parent_name, parent_smiles)
            product_desc = self.analyze_molecule(product_name, product_smiles)

            mw_delta = round(parent_desc["molecular_weight"] - product_desc["molecular_weight"], 3)
            ester_delta = parent_desc["ester_group_count"] - product_desc["ester_group_count"]
            carboxyl_delta = parent_desc["carboxyl_group_count"] - product_desc["carboxyl_group_count"]
            methoxy_delta = parent_desc["methoxy_group_count"] - product_desc["methoxy_group_count"]
            hydroxyl_gain = product_desc["hydroxyl_group_count"] - parent_desc["hydroxyl_group_count"]
            acetal_delta = parent_desc["acetal_group_count"] - product_desc["acetal_group_count"]
            hba_delta = parent_desc["hba"] - product_desc["hba"]
            ring_delta = parent_desc["ring_count"] - product_desc["ring_count"]
            hbd_gain = product_desc["hbd"] - parent_desc["hbd"]
            thioglycoside_delta = (
                parent_desc["thioglycoside_group_count"] - product_desc["thioglycoside_group_count"]
            )
            isothiocyanate_gain = (
                product_desc["isothiocyanate_group_count"]
                - parent_desc["isothiocyanate_group_count"]
            )

            is_ester_hydrolysis = (mw_delta > 0.0) and (ester_delta >= 1)
            is_decarboxylation = (mw_delta > 0.0) and (carboxyl_delta >= 1)
            is_enol_ether_demethylation = (
                (abs(mw_delta - 14.027) < 0.1)
                and (methoxy_delta >= 1)
                and (hydroxyl_gain >= 1)
            )
            is_acetal_deglycosylation = (
                (mw_delta >= 100.0)
                and (acetal_delta >= 1)
                and (hba_delta >= 2)
            )
            is_ether_ring_opening_isomerization = (
                (abs(mw_delta) < 0.05)
                and (parent_desc["formula"] == product_desc["formula"])
                and (ring_delta >= 1)
                and (hydroxyl_gain >= 1)
                and (hbd_gain >= 1)
            )
            is_thioglycoside_activation = (
                (mw_delta >= 150.0)
                and (thioglycoside_delta >= 1)
                and (isothiocyanate_gain >= 1)
            )
            passed = (
                is_ester_hydrolysis
                or is_decarboxylation
                or is_enol_ether_demethylation
                or is_acetal_deglycosylation
                or is_ether_ring_opening_isomerization
                or is_thioglycoside_activation
            )
            transform_kind = (
                "ester_hydrolysis"
                if is_ester_hydrolysis
                else (
                    "thermal_decarboxylation"
                    if is_decarboxylation
                    else (
                        "enol_ether_demethylation"
                        if is_enol_ether_demethylation
                        else (
                            "acetal_deglycosylation"
                            if is_acetal_deglycosylation
                            else (
                                "ether_ring_opening_isomerization"
                                if is_ether_ring_opening_isomerization
                                else (
                                    "thioglycoside_isothiocyanate_activation"
                                    if is_thioglycoside_activation
                                    else "unconfirmed"
                                )
                            )
                        )
                    )
                )
            )

            out_payload = {
                "parent": parent_desc,
                "product": product_desc,
                "molecular_weight_loss_da": mw_delta,
                "ester_groups_hydrolyzed": ester_delta,
                "carboxyl_groups_removed": carboxyl_delta,
                "methoxy_groups_hydrolyzed": methoxy_delta,
                "hydroxyl_groups_gained": hydroxyl_gain,
                "acetal_groups_cleaved": acetal_delta,
                "rings_opened": ring_delta,
                "thioglycoside_groups_cleaved": thioglycoside_delta,
                "isothiocyanate_groups_formed": isothiocyanate_gain,
                "transformation_type": transform_kind,
                "hydrolysis_confirmed": passed,
            }
            if is_ester_hydrolysis:
                summary = (
                    f"RDKit verified Śodhana ester hydrolysis {parent_name} → {product_name} "
                    f"(ΔMW = -{mw_delta:.2f} Da, -{ester_delta} ester group(s))."
                )
            elif is_decarboxylation:
                summary = (
                    f"RDKit verified Śodhana thermal decarboxylation {parent_name} → {product_name} "
                    f"(ΔMW = -{mw_delta:.3f} Da, -{carboxyl_delta} -COOH group)."
                )
            elif is_enol_ether_demethylation:
                summary = (
                    f"RDKit verified Śodhana tropolone/enol-ether O-demethylation {parent_name} → {product_name} "
                    f"(ΔMW = -{mw_delta:.3f} Da, -{methoxy_delta} -OCH₃, +{hydroxyl_gain} -OH)."
                )
            elif is_acetal_deglycosylation:
                summary = (
                    f"RDKit verified Śodhana glycosidic/lignan acetal cleavage {parent_name} → {product_name} "
                    f"(ΔMW = -{mw_delta:.3f} Da, -{acetal_delta} acetal/ketal center(s), -{hba_delta} HBA)."
                )
            elif is_ether_ring_opening_isomerization:
                summary = (
                    f"RDKit verified Śodhana thermal ether ring-opening isomerization {parent_name} → {product_name} "
                    f"(isomeric ΔMW = 0.000 Da, {parent_desc['formula']}, -{ring_delta} cyclic ether ring, +{hydroxyl_gain} allylic -OH)."
                )
            elif is_thioglycoside_activation:
                summary = (
                    f"RDKit verified classical Saṃskāra thioglycoside → isothiocyanate activation {parent_name} → {product_name} "
                    f"(ΔMW = -{mw_delta:.3f} Da, -{thioglycoside_delta} S-glycoside, +{isothiocyanate_gain} -N=C=S)."
                )
            else:
                summary = (
                    f"RDKit did NOT confirm any of the 6 Śodhana/Saṃskāra reaction classes for {parent_name} → {product_name} "
                    f"(ΔMW = -{mw_delta:.2f} Da, ester_delta={ester_delta}, carboxyl_delta={carboxyl_delta}, acetal_delta={acetal_delta}, ring_delta={ring_delta}, thio_delta={thioglycoside_delta})."
                )
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.RDKIT_CHEMO,
                verifier_version="rdkit-chemo-0.6.0",
                status=VerifierStatus.PASSED if passed else VerifierStatus.FAILED,
                input_hash=input_hash,
                output_hash=sha256_canonical(out_payload),
                summary=summary,
                payload=out_payload,
            )
        except Exception as exc:
            err_payload = {"error": str(exc)}
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.RDKIT_CHEMO,
                verifier_version="rdkit-chemo-0.1.0",
                status=VerifierStatus.ERROR,
                input_hash=input_hash,
                output_hash=sha256_canonical(err_payload),
                summary=f"Chemo hydrolysis verification error: {exc}",
                payload=err_payload,
            )

    def verify_protocol_network(
        self,
        protocol: ProtocolGraph,
        *,
        allow_network_ppi: bool = False,
    ) -> VerifierArtifact:
        """Build an uncertainty-propagated Herb -> Species -> Compound -> Target -> PPI graph."""
        input_hash = sha256_canonical(protocol.model_dump(mode="json"))
        artifact_id = f"chemo-net-{uuid.uuid4().hex[:10]}"

        graph = nx.DiGraph()
        target_weights: dict[str, float] = {}
        compound_descriptors: list[dict[str, Any]] = []
        raw_compounds_for_medchem: list[dict[str, Any]] = []
        species_entropies: dict[str, float] = {}

        for sr in protocol.species_resolutions:
            herb_node = f"herb:{sr.classical_term_iast}"
            graph.add_node(herb_node, kind="herb", entropy_bits=round(sr.shannon_entropy_bits, 4))
            species_entropies[sr.classical_term_iast] = round(sr.shannon_entropy_bits, 4)

            for cand in sr.candidates:
                sp_node = f"species:{cand.scientific_name}"
                graph.add_node(sp_node, kind="species", region=cand.region)
                graph.add_edge(herb_node, sp_node, relation="CANDIDATE_TAXON", probability=cand.probability)

                phytos = self.imppat.get_phytochemicals_for_species(cand.scientific_name)
                for p in phytos:
                    raw_compounds_for_medchem.append(p)
                    desc = self.analyze_molecule(p["compound_name"], p["smiles"])
                    desc["source_species"] = cand.scientific_name
                    desc["propagated_probability"] = cand.probability
                    compound_descriptors.append(desc)

                    comp_node = f"compound:{p['compound_name']}"
                    graph.add_node(comp_node, kind="compound", mw=desc["molecular_weight"], clogp=desc["clogp"])
                    graph.add_edge(sp_node, comp_node, relation="CONTAINS", probability=cand.probability)

                    for target in p.get("targets", ()):
                        tgt_node = f"target:{target}"
                        graph.add_node(tgt_node, kind="target")
                        graph.add_edge(comp_node, tgt_node, relation="MODULATES", weight=cand.probability)
                        target_weights[target] = min(1.0, target_weights.get(target, 0.0) + cand.probability)

        all_targets = sorted(target_weights.keys())
        ppi_edges = self.string_ppi.fetch_interactions(
            all_targets, allow_network=allow_network_ppi
        )
        for edge in ppi_edges:
            graph.add_edge(
                f"target:{edge['gene_a']}",
                f"target:{edge['gene_b']}",
                relation="PPI",
                score=edge["score"],
            )

        medchem_triage = summarize_formulation_medchem(
            raw_compounds_for_medchem, allow_network=allow_network_ppi
        )

        # Compute uncertainty bounds from worst-case vs best-case botanical candidate weights
        top_probs = [sr.candidates[0].probability for sr in protocol.species_resolutions]
        min_probs = [sr.candidates[-1].probability for sr in protocol.species_resolutions]
        uncertainty_low = round(min(min_probs), 4) if min_probs else 0.0
        uncertainty_high = round(min(top_probs), 4) if top_probs else 1.0

        passed = len(compound_descriptors) > 0 and len(all_targets) > 0
        out_payload = {
            "protocol_id": protocol.protocol_id,
            "node_count": graph.number_of_nodes(),
            "edge_count": graph.number_of_edges(),
            "compounds_verified": len(compound_descriptors),
            "unique_targets": all_targets,
            "probability_weighted_targets": {
                k: round(v, 4) for k, v in sorted(target_weights.items(), key=lambda kv: -kv[1])
            },
            "ppi_edge_count": len(ppi_edges),
            "ppi_edges": ppi_edges,
            "species_entropies_bits": species_entropies,
            "uncertainty_bounds": [uncertainty_low, uncertainty_high],
            "medchem_triage": medchem_triage,
            "sample_descriptors": compound_descriptors[:6],
        }
        summary = (
            f"Chemo network verified for '{protocol.formulation_name_iast}': "
            f"{len(compound_descriptors)} RDKit-valid phytochemical links, "
            f"{len(all_targets)} targets, {len(ppi_edges)} PPI edges, "
            f"PAINS-free={medchem_triage['pains_free_ratio']:.0%}, "
            f"max pChEMBL={medchem_triage['max_pchembl']}, "
            f"uncertainty=[{uncertainty_low}, {uncertainty_high}]."
            if passed
            else f"Chemo network produced insufficient compound/target grounding for '{protocol.formulation_name_iast}'."
        )
        return VerifierArtifact(
            artifact_id=artifact_id,
            verifier=VerifierKind.RDKIT_CHEMO,
            verifier_version="rdkit-networkx-0.1.0",
            status=VerifierStatus.PASSED if passed else VerifierStatus.FAILED,
            input_hash=input_hash,
            output_hash=sha256_canonical(out_payload),
            summary=summary,
            payload=out_payload,
        )
