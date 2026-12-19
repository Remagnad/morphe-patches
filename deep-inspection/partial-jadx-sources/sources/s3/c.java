package s3;

import android.animation.TypeEvaluator;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class c implements TypeEvaluator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c f21935a = new c();

    @Override // android.animation.TypeEvaluator
    public final Object evaluate(float f10, Object obj, Object obj2) {
        int iIntValue = ((Integer) obj).intValue();
        float f11 = ((iIntValue >> 24) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f12 = ((iIntValue >> 16) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f13 = ((iIntValue >> 8) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f14 = (iIntValue & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        int iIntValue2 = ((Integer) obj2).intValue();
        float f15 = ((iIntValue2 >> 24) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f16 = ((iIntValue2 >> 16) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f17 = ((iIntValue2 >> 8) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f18 = (iIntValue2 & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float fPow = (float) Math.pow(f12, 2.2d);
        float fPow2 = (float) Math.pow(f13, 2.2d);
        float fPow3 = (float) Math.pow(f14, 2.2d);
        float fPow4 = (float) Math.pow(f16, 2.2d);
        float fPow5 = (float) Math.pow(f17, 2.2d);
        float fPow6 = (float) Math.pow(f18, 2.2d);
        float fC = com.honeyspace.ui.common.parser.a.c(f15, f11, f10, f11);
        float fC2 = com.honeyspace.ui.common.parser.a.c(fPow4, fPow, f10, fPow);
        float fC3 = com.honeyspace.ui.common.parser.a.c(fPow5, fPow2, f10, fPow2);
        float fC4 = com.honeyspace.ui.common.parser.a.c(fPow6, fPow3, f10, fPow3);
        float fPow7 = ((float) Math.pow(fC2, 0.45454545454545453d)) * 255.0f;
        float fPow8 = ((float) Math.pow(fC3, 0.45454545454545453d)) * 255.0f;
        return Integer.valueOf(Math.round(((float) Math.pow(fC4, 0.45454545454545453d)) * 255.0f) | (Math.round(fPow7) << 16) | (Math.round(fC * 255.0f) << 24) | (Math.round(fPow8) << 8));
    }
}
