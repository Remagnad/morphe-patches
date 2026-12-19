package i5;

import android.content.res.TypedArray;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import w0.h;

/* JADX INFO: loaded from: classes.dex */
public final class b extends h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f14057i;

    public b(int i6) {
        this.f14057i = i6;
        if (i6 != 1) {
            ((c) this.f24615h).f14073p = true;
        } else {
            ((c) this.f24615h).f14073p = false;
        }
    }

    @Override // w0.h
    public final h b(TypedArray typedArray) {
        switch (this.f14057i) {
            case 1:
                super.b(typedArray);
                boolean zHasValue = typedArray.hasValue(2);
                Object obj = this.f24615h;
                if (zHasValue) {
                    c cVar = (c) obj;
                    cVar.f14062e = (typedArray.getColor(2, cVar.f14062e) & 16777215) | (cVar.f14062e & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                }
                if (typedArray.hasValue(12)) {
                    c cVar2 = (c) obj;
                    cVar2.f14061d = typedArray.getColor(12, cVar2.f14061d);
                }
                return this;
            default:
                return super.b(typedArray);
        }
    }
}
