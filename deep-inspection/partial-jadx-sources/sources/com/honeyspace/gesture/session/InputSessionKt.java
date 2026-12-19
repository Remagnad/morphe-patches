package com.honeyspace.gesture.session;

import android.view.MotionEvent;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.ListIterator;
import mm.f;
import nm.m;
import nm.o;

/* JADX INFO: loaded from: classes.dex */
public final class InputSessionKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final MotionEvent obtainCancel(MotionEvent motionEvent) {
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        motionEventObtain.setAction(3);
        return motionEventObtain;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v1, types: [nm.o] */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.util.ArrayList] */
    public static final <T> f splitBy(List<? extends T> list, T t10) {
        ArrayList arrayList = new ArrayList();
        for (T t11 : list) {
            if (!(!k.d(t10, t11))) {
                break;
            }
            arrayList.add(t11);
        }
        boolean zIsEmpty = list.isEmpty();
        Object objW0 = o.f18313e;
        if (!zIsEmpty) {
            ListIterator<? extends T> listIterator = list.listIterator(list.size());
            while (listIterator.hasPrevious()) {
                if (!(!k.d(t10, listIterator.previous()))) {
                    listIterator.next();
                    int size = list.size() - listIterator.nextIndex();
                    if (size != 0) {
                        objW0 = new ArrayList(size);
                        while (listIterator.hasNext()) {
                            objW0.add(listIterator.next());
                        }
                    }
                }
            }
            objW0 = m.W0(list);
        }
        return new f(arrayList, objW0);
    }
}
