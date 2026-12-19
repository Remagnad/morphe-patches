package com.honeyspace.sdk;

import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;
import gn.b;
import hn.g;
import in.a;
import in.c;
import in.d;
import jn.r0;
import jn.u;
import jn.v;
import jn.z0;
import ln.m;

/* JADX INFO: loaded from: classes.dex */
public final class HoneyPositionData$$serializer implements v {
    public static final HoneyPositionData$$serializer INSTANCE;
    private static final /* synthetic */ r0 descriptor;

    static {
        HoneyPositionData$$serializer honeyPositionData$$serializer = new HoneyPositionData$$serializer();
        INSTANCE = honeyPositionData$$serializer;
        r0 r0Var = new r0("com.honeyspace.sdk.HoneyPositionData", honeyPositionData$$serializer, 16);
        r0Var.i(ExternalMethodEvent.POSITION_X);
        r0Var.i(ExternalMethodEvent.POSITION_Y);
        r0Var.i("width");
        r0Var.i("height");
        r0Var.i("marginLeft");
        r0Var.i("marginTop");
        r0Var.i("marginRight");
        r0Var.i("marginBottom");
        r0Var.i("landPositionX");
        r0Var.i("landPositionY");
        r0Var.i("landWidth");
        r0Var.i("landHeight");
        r0Var.i("landMarginLeft");
        r0Var.i("landMarginTop");
        r0Var.i("landMarginRight");
        r0Var.i("landMarginBottom");
        descriptor = r0Var;
    }

    private HoneyPositionData$$serializer() {
    }

    @Override // jn.v
    public b[] childSerializers() {
        u uVar = u.f15844b;
        return new b[]{uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar, uVar};
    }

    @Override // gn.a
    public HoneyPositionData deserialize(c cVar) {
        int i6;
        k.m(cVar, "decoder");
        g descriptor2 = getDescriptor();
        a aVarI = cVar.i(descriptor2);
        aVarI.t();
        int i10 = 0;
        float fY = 0.0f;
        float fY2 = 0.0f;
        float fY3 = 0.0f;
        float fY4 = 0.0f;
        float fY5 = 0.0f;
        float fY6 = 0.0f;
        float fY7 = 0.0f;
        float fY8 = 0.0f;
        float fY9 = 0.0f;
        float fY10 = 0.0f;
        float fY11 = 0.0f;
        float fY12 = 0.0f;
        float fY13 = 0.0f;
        float fY14 = 0.0f;
        float f10 = 0.0f;
        float f11 = 0.0f;
        boolean z2 = true;
        while (z2) {
            int iA = aVarI.a(descriptor2);
            switch (iA) {
                case -1:
                    z2 = false;
                    i6 = i10;
                    i10 = i6;
                    break;
                case 0:
                    fY = aVarI.y(descriptor2, 0);
                    i10 |= 1;
                    i6 = i10;
                    i10 = i6;
                    break;
                case 1:
                    i10 |= 2;
                    fY2 = aVarI.y(descriptor2, 1);
                    break;
                case 2:
                    fY3 = aVarI.y(descriptor2, 2);
                    i6 = i10 | 4;
                    i10 = i6;
                    break;
                case 3:
                    fY4 = aVarI.y(descriptor2, 3);
                    i6 = i10 | 8;
                    i10 = i6;
                    break;
                case 4:
                    fY5 = aVarI.y(descriptor2, 4);
                    i6 = i10 | 16;
                    i10 = i6;
                    break;
                case 5:
                    fY6 = aVarI.y(descriptor2, 5);
                    i6 = i10 | 32;
                    i10 = i6;
                    break;
                case 6:
                    fY7 = aVarI.y(descriptor2, 6);
                    i6 = i10 | 64;
                    i10 = i6;
                    break;
                case 7:
                    fY8 = aVarI.y(descriptor2, 7);
                    i6 = i10 | 128;
                    i10 = i6;
                    break;
                case 8:
                    fY9 = aVarI.y(descriptor2, 8);
                    i6 = i10 | 256;
                    i10 = i6;
                    break;
                case 9:
                    fY10 = aVarI.y(descriptor2, 9);
                    i6 = i10 | AppTransitionParams.TransitionParams.FLAG_ALPHA;
                    i10 = i6;
                    break;
                case 10:
                    fY11 = aVarI.y(descriptor2, 10);
                    i6 = i10 | 1024;
                    i10 = i6;
                    break;
                case 11:
                    fY12 = aVarI.y(descriptor2, 11);
                    i6 = i10 | ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION;
                    i10 = i6;
                    break;
                case 12:
                    fY13 = aVarI.y(descriptor2, 12);
                    i6 = i10 | AppTransitionParams.TransitionParams.FLAG_SCALE;
                    i10 = i6;
                    break;
                case 13:
                    fY14 = aVarI.y(descriptor2, 13);
                    i6 = i10 | AppTransitionParams.TransitionParams.FLAG_CROP;
                    i10 = i6;
                    break;
                case 14:
                    float fY15 = aVarI.y(descriptor2, 14);
                    i10 |= AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON;
                    f10 = fY15;
                    break;
                case 15:
                    float fY16 = aVarI.y(descriptor2, 15);
                    i10 |= AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM;
                    f11 = fY16;
                    break;
                default:
                    throw new gn.c(iA);
            }
        }
        aVarI.f(descriptor2);
        return new HoneyPositionData(i10, fY, fY2, fY3, fY4, fY5, fY6, fY7, fY8, fY9, fY10, fY11, fY12, fY13, fY14, f10, f11, (z0) null);
    }

    @Override // gn.a
    public g getDescriptor() {
        return descriptor;
    }

    @Override // gn.b
    public void serialize(d dVar, HoneyPositionData honeyPositionData) {
        k.m(dVar, "encoder");
        k.m(honeyPositionData, "value");
        g descriptor2 = getDescriptor();
        m mVarA = ((m) dVar).a(descriptor2);
        HoneyPositionData.write$Self(honeyPositionData, mVarA, descriptor2);
        mVarA.o(descriptor2);
    }

    @Override // jn.v
    public b[] typeParametersSerializers() {
        return uh.a.f24094m;
    }
}
