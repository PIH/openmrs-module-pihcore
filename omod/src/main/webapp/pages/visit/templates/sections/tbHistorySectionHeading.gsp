
<span class="encounter-name title encounter-span">
    <i class="{{ section.icon }}"></i>  {{ section.label | translate }}
    <i class="icon-exclamation-sign highlight" ng-show="doesNotHaveExistingObs && !hideIncompleteAlert"></i>
</span> <!-- encounter-type class added for smoke tests -->
<span class="no-data-text" ng-show="noDataEntered()">${ ui.message("pihcore.visitNote.noDataEntered") }</span>

<span class="obs-span">
    <!-- HIV serostatus (CIEL:159427) -->
    <span ng-repeat="obs in encounter.obs | byConcept:Concepts.hivTestResult">
        ${ ui.message("pihcore.lab.hiv.title") }: {{ obs | obs:"value" }}
    </span>

    <!-- separator between HIV serostatus and co-morbidities -->
    <span ng-show="(encounter.obs | byConcept:Concepts.hivTestResult).length > 0 && (encounter.obs | byConcept:Concepts.pastMedicalHistoryConstruct).length > 0">;</span>

    <!-- Co-morbidities (past medical history construct) -->
    <span ng-show="(encounter.obs | byConcept:Concepts.pastMedicalHistoryConstruct).length > 0">
        ${ ui.message("pihcore.comorbidities.label") }:
    </span>
    <span ng-repeat="obs in encounter.obs | byConcept:Concepts.pastMedicalHistoryConstruct">
        {{ obs | valueFirstGroupMember:[ Concepts.diabetes, Concepts.hypertension, Concepts.heartDisease, Concepts.mentalDisorder, Concepts.surgery,
            Concepts.asthma, Concepts.epilepsy, Concepts.hivDisease, Concepts.sexuallyTransmittedInfection, Concepts.congenitalMalformation,
            Concepts.traumaticInjury, Concepts.malnutrition, Concepts.measles, Concepts.tuberculosis, Concepts.varicella, Concepts.diphtheria,
            Concepts.acuteRheumaticFever, Concepts.sickleCellDisease, Concepts.gestationalHypertension, Concepts.preeclampsia, Concepts.eclampsia,
            Concepts.otherNonCoded ] | omrsDisplay }}{{ \$last ? "" : ", " }}
    </span>
</span>

<span ng-show="showEncounterDetails" ng-include="'templates/showEncounterDetails.page'" />
