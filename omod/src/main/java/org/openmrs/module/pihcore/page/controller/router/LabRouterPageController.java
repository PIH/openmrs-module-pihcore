package org.openmrs.module.pihcore.page.controller.router;

import org.openmrs.Patient;
import org.openmrs.ui.framework.page.Redirect;
import org.springframework.web.bind.annotation.RequestParam;

public class LabRouterPageController {

    public Redirect controller(@RequestParam(value = "patient", required = false) Patient patient) {
        if (patient != null) {
            return new Redirect("pihapps/labs/patientLabResults.page?patient=" + patient.getUuid());
        }
        return new Redirect("pihapps/labs/labOrderList.page");
    }
}
