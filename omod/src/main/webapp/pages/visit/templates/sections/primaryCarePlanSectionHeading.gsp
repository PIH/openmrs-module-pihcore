<span class="encounter-name title encounter-span">
    <i class="{{ section.icon }}"></i>  {{ section.label | translate }}
    <i class="icon-exclamation-sign highlight" ng-show="doesNotHaveExistingObs && !hideIncompleteAlert"></i>
</span> <!-- encounter-type class added for smoke tests -->
<span class="no-data-text" ng-show="noDataEntered()">${ ui.message("pihcore.visitNote.noDataEntered") }</span>
<span class="obs-span">

    <span>{{ encounter.obs | byConcept:Concepts.dispositionConstruct:true | dispositionLong }}  </span>

    <!-- add a hyphen between disposition and tests -->
    <span ng-show="(encounter.obs | byConcept:Concepts.dispositionConstruct).length > 0 && ((encounter.obs|byConcept:Concepts.labTestOrderedCoded).length > 0 || (encounter.obs | byConcept:Concepts.prescriptionConstruct).length > 0)" >--&nbsp;</span>

    <span ng-repeat="obs in encounter.obs | byConcept:Concepts.labTestOrderedCoded">
        {{ obs |  obs:"value" }}{{ \$last ? "" : "," }}
    </span>

    <!-- add a comma between tests and medications -->
    <span ng-show="(encounter.obs|byConcept:Concepts.labTestOrderedCoded).length > 0 && (encounter.obs | byConcept:Concepts.prescriptionConstruct).length > 0" >--&nbsp;</span>

    <span ng-repeat="obs in encounter.obs | byConcept:Concepts.prescriptionConstruct">
        {{ (obs | groupMember:Concepts.medicationOrders).value.concept | omrsDisplay }}{{ \$last ? "" : "," }}
    </span>
    <span ng-repeat="drugOrder in encounter.orders | byOrderType:OrderTypes.drugOrder ">
        {{ drugOrder.concept | omrsDisplay }}{{ \$last ? "" : "," }}
    </span>

    <!-- radiology test orders (eg. chest x-ray ordered from the Lesotho MDR-TB plan); only shown if ordered -->
    <!-- add a hyphen between anything above and the radiology orders -->
    <span ng-show="(encounter.orders | byOrderType:OrderTypes.radiologyTestOrder | newOrdersNotDiscontinued).length > 0 && ((encounter.obs | byConcept:Concepts.dispositionConstruct).length > 0 || (encounter.obs | byConcept:Concepts.labTestOrderedCoded).length > 0 || (encounter.obs | byConcept:Concepts.prescriptionConstruct).length > 0 || (encounter.orders | byOrderType:OrderTypes.drugOrder).length > 0)" >--&nbsp;</span>

    <span ng-repeat="radiologyOrder in encounter.orders | byOrderType:OrderTypes.radiologyTestOrder | newOrdersNotDiscontinued">
        {{ radiologyOrder.concept | omrsDisplay }}<span ng-show="radiologyOrder.urgency == 'STAT'"> (STAT)</span>{{ \$last ? "" : "," }}
    </span>
</span>
<span ng-show="showEncounterDetails" ng-include="'templates/showEncounterDetails.page'" />
