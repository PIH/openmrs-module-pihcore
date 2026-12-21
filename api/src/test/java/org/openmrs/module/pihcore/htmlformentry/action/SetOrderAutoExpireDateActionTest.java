package org.openmrs.module.pihcore.htmlformentry.action;

import org.apache.commons.lang.time.DateUtils;
import org.junit.jupiter.api.Test;
import org.openmrs.Encounter;
import org.openmrs.Order;
import org.openmrs.TestOrder;
import org.openmrs.api.context.Context;
import org.openmrs.module.htmlformentry.FormEntrySession;
import org.openmrs.module.pihcore.PihCoreContextSensitiveTest;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

public class SetOrderAutoExpireDateActionTest extends PihCoreContextSensitiveTest {

    // in standardTestDataset.xml, order 7 is an active, non-discontinue TestOrder in encounter 6, with no auto-expire date
    private static final int TEST_ORDER_ID = 7;

    private static final int ENCOUNTER_ID = 6;

    @Test
    public void applyAction_shouldSaveAutoExpireDateOnTestOrderAlreadyWrittenToTheDatabase() {
        Order order = Context.getOrderService().getOrder(TEST_ORDER_ID);
        assertInstanceOf(TestOrder.class, order);
        assertNull(order.getEffectiveStopDate());

        Encounter encounter = Context.getEncounterService().getEncounter(ENCOUNTER_ID);
        FormEntrySession session = mock(FormEntrySession.class);
        when(session.getEncounter()).thenReturn(encounter);

        new SetOrderAutoExpireDateAction().applyAction(session);

        // the form submission's transaction flushes after the action has run; ImmutableOrderInterceptor
        // must not reject the autoExpireDate change at that point
        Context.flushSession();
        Context.clearSession();

        Order reloaded = Context.getOrderService().getOrder(TEST_ORDER_ID);
        assertEquals(DateUtils.addDays(reloaded.getDateActivated(), 30), reloaded.getAutoExpireDate());
    }
}
