package com.honeyspace.gesture.session;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.inputconsumer.InputConsumer;
import dn.h;
import dn.n;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.function.Predicate;
import java.util.stream.Stream;
import kotlin.jvm.internal.k;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class InputSession$2$1 extends k implements c {
    final /* synthetic */ InputSession this$0;

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.InputSession$2$1$5, reason: invalid class name */
    public /* synthetic */ class AnonymousClass5 extends kotlin.jvm.internal.a implements c {
        public AnonymousClass5(Object obj) {
            super(1, obj, h.class, "startsWith", "startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z", 1);
        }

        @Override // um.c
        public final Boolean invoke(String str) {
            gi.k.m(str, "p0");
            return Boolean.valueOf(n.F0((String) this.receiver, str));
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InputSession$2$1(InputSession inputSession) {
        super(1);
        this.this$0 = inputSession;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invoke$lambda$4(c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((InputConsumer) obj);
        return mm.n.f17980a;
    }

    public final void invoke(InputConsumer inputConsumer) {
        gi.k.m(inputConsumer, "activated");
        if (!gi.k.d(this.this$0.activatedConsumer, InputSession.NOT_SET)) {
            List list = this.this$0.inputConsumers;
            InputSession inputSession = this.this$0;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                if (gi.k.d(inputSession.activatedConsumer.getName(), ((InputConsumer) obj).getName())) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((InputConsumer) it.next()).setDelegateActivated(true);
            }
            Stream streamOf = Stream.of((Object[]) new String[]{"HomeScreen", "RecentsScreen", "OtherActivity"});
            final AnonymousClass5 anonymousClass5 = new AnonymousClass5(this.this$0.activatedConsumer.getTag());
            if (!streamOf.anyMatch(new Predicate() { // from class: com.honeyspace.gesture.session.a
                @Override // java.util.function.Predicate
                public final boolean test(Object obj2) {
                    return InputSession$2$1.invoke$lambda$4(anonymousClass5, obj2);
                }
            }) || gi.k.d(inputConsumer.getTag(), this.this$0.activatedConsumer.getTag())) {
                return;
            }
            this.this$0.activatedConsumer.setCancelByActivated(true);
            this.this$0.activatedConsumer.finishTaskMoveAnimation();
            return;
        }
        LogTagBuildersKt.info(this.this$0, "inputConsumer activated: " + inputConsumer.getName());
        if (this.this$0.needPilferPointers(inputConsumer)) {
            this.this$0.inputMonitor.pilferPointers();
        }
        this.this$0.activatedConsumer = inputConsumer;
        this.this$0.needToFilterChildConsumer = true;
        List list2 = this.this$0.inputConsumers;
        ArrayList<InputConsumer> arrayList2 = new ArrayList();
        for (Object obj2 : list2) {
            if (!((InputConsumer) obj2).getActivated()) {
                arrayList2.add(obj2);
            }
        }
        InputSession inputSession2 = this.this$0;
        for (InputConsumer inputConsumer2 : arrayList2) {
            inputConsumer2.setCancelByActivated(true);
            if (gi.k.d(inputSession2.activatedConsumer.getName(), "SearcleInputConsumer")) {
                inputConsumer2.finishTaskMoveAnimation();
            }
        }
    }
}
