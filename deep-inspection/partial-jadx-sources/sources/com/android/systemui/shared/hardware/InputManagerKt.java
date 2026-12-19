package com.android.systemui.shared.hardware;

import android.hardware.input.InputManager;
import android.view.InputDevice;
import cn.e;
import cn.j;
import cn.m;
import java.util.Iterator;
import kotlin.jvm.internal.k;
import um.c;
import y0.b1;

/* JADX INFO: loaded from: classes.dex */
public final class InputManagerKt {

    /* JADX INFO: renamed from: com.android.systemui.shared.hardware.InputManagerKt$getInputDeviceSequence$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        final /* synthetic */ InputManager $this_getInputDeviceSequence;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(InputManager inputManager) {
            super(1);
            this.$this_getInputDeviceSequence = inputManager;
        }

        public final InputDevice invoke(int i6) {
            return this.$this_getInputDeviceSequence.getInputDevice(i6);
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            return invoke(((Number) obj).intValue());
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.shared.hardware.InputManagerKt$hasAnyStylusSource$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01201 extends k implements c {
        public static final C01201 INSTANCE = new C01201();

        public C01201() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(InputDevice inputDevice) {
            gi.k.m(inputDevice, "it");
            return Boolean.valueOf(InputDeviceKt.isAnyStylusSource(inputDevice));
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.shared.hardware.InputManagerKt$hasExternalStylusSource$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01211 extends k implements c {
        public static final C01211 INSTANCE = new C01211();

        public C01211() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(InputDevice inputDevice) {
            gi.k.m(inputDevice, "it");
            return Boolean.valueOf(InputDeviceKt.isExternalStylusSource(inputDevice));
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.shared.hardware.InputManagerKt$hasInternalStylusSource$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01221 extends k implements c {
        public static final C01221 INSTANCE = new C01221();

        public C01221() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(InputDevice inputDevice) {
            gi.k.m(inputDevice, "it");
            return Boolean.valueOf(InputDeviceKt.isInternalStylusSource(inputDevice));
        }
    }

    public static final InputDevice findInputDevice(InputManager inputManager, c cVar) {
        Object next;
        gi.k.m(inputManager, "<this>");
        gi.k.m(cVar, "predicate");
        Iterator it = getInputDeviceSequence(inputManager).iterator();
        while (it.hasNext()) {
            next = it.next();
            if (((Boolean) cVar.invoke((InputDevice) next)).booleanValue()) {
                return (InputDevice) next;
            }
        }
        next = null;
        return (InputDevice) next;
    }

    public static final j getInputDeviceSequence(InputManager inputManager) {
        gi.k.m(inputManager, "<this>");
        int[] inputDeviceIds = inputManager.getInputDeviceIds();
        gi.k.l(inputDeviceIds, "inputDeviceIds");
        return m.F0(inputDeviceIds.length == 0 ? e.f4700a : new b1(1, inputDeviceIds), new AnonymousClass1(inputManager));
    }

    public static final boolean hasAnyStylusSource(InputManager inputManager) {
        gi.k.m(inputManager, "<this>");
        return hasInputDevice(inputManager, C01201.INSTANCE);
    }

    public static final boolean hasExternalStylusSource(InputManager inputManager) {
        gi.k.m(inputManager, "<this>");
        return hasInputDevice(inputManager, C01211.INSTANCE);
    }

    public static final boolean hasInputDevice(InputManager inputManager, c cVar) {
        gi.k.m(inputManager, "<this>");
        gi.k.m(cVar, "predicate");
        Iterator it = getInputDeviceSequence(inputManager).iterator();
        while (it.hasNext()) {
            if (((Boolean) cVar.invoke((InputDevice) it.next())).booleanValue()) {
                return true;
            }
        }
        return false;
    }

    public static final boolean hasInternalStylusSource(InputManager inputManager) {
        gi.k.m(inputManager, "<this>");
        return hasInputDevice(inputManager, C01221.INSTANCE);
    }
}
