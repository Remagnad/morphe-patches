package com.android.systemui.shared.condition;

import cn.n;
import gi.k;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Collection;

/* JADX INFO: loaded from: classes.dex */
public final class Evaluator {
    public static final Evaluator INSTANCE = new Evaluator();
    public static final int OP_AND = 0;
    public static final int OP_OR = 1;

    @Retention(RetentionPolicy.SOURCE)
    public @interface ConditionOperand {
    }

    private Evaluator() {
    }

    private final Boolean threeValuedAndOrOr(Collection<Boolean> collection, boolean z2) {
        boolean z3 = false;
        for (Boolean bool : collection) {
            if (bool == null) {
                z3 = true;
            } else if (k.d(bool, Boolean.valueOf(z2))) {
                return Boolean.valueOf(z2);
            }
        }
        if (z3) {
            return null;
        }
        return Boolean.valueOf(!z2);
    }

    public final Boolean evaluate(Collection<? extends Condition> collection, int i6) {
        k.m(collection, "conditions");
        if (collection.isEmpty()) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : collection) {
            Condition condition = (Condition) obj;
            if (condition.isConditionSet() && condition.isOverridingCondition()) {
                arrayList.add(obj);
            }
        }
        if (!arrayList.isEmpty()) {
            collection = arrayList;
        }
        ArrayList arrayList2 = new ArrayList(n.u0(collection, 10));
        for (Condition condition2 : collection) {
            arrayList2.add(condition2.isConditionSet() ? Boolean.valueOf(condition2.isConditionMet()) : null);
        }
        return evaluate$frameworks__base__packages__SystemUI__shared__android_common__SystemUISharedLib(arrayList2, i6);
    }

    public final Boolean evaluate$frameworks__base__packages__SystemUI__shared__android_common__SystemUISharedLib(Collection<Boolean> collection, int i6) {
        k.m(collection, "values");
        if (collection.isEmpty()) {
            return null;
        }
        if (i6 == 0) {
            return threeValuedAndOrOr(collection, false);
        }
        if (i6 != 1) {
            return null;
        }
        return threeValuedAndOrOr(collection, true);
    }
}
