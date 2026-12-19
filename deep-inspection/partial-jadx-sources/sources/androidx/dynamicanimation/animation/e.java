package androidx.dynamicanimation.animation;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class e extends j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1915a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(String str, int i6) {
        super(str);
        this.f1915a = i6;
    }

    public final float a(View view) {
        switch (this.f1915a) {
            case 2:
                return view.getAlpha();
            case 8:
                return view.getScaleX();
            case 9:
                return view.getScaleY();
            case 10:
                return view.getRotation();
            case 11:
                return view.getRotationX();
            default:
                return view.getRotationY();
        }
    }

    public final void b(View view, float f10) {
        switch (this.f1915a) {
            case 2:
                view.setAlpha(f10);
                break;
            case 8:
                view.setScaleX(f10);
                break;
            case 9:
                view.setScaleY(f10);
                break;
            case 10:
                view.setRotation(f10);
                break;
            case 11:
                view.setRotationX(f10);
                break;
            default:
                view.setRotationY(f10);
                break;
        }
    }

    @Override // androidx.dynamicanimation.animation.o
    public final /* bridge */ /* synthetic */ float getValue(Object obj) {
        switch (this.f1915a) {
            case 2:
                break;
            case 8:
                break;
            case 9:
                break;
            case 10:
                break;
            case 11:
                break;
        }
        return a((View) obj);
    }

    @Override // androidx.dynamicanimation.animation.o
    public final /* bridge */ /* synthetic */ void setValue(Object obj, float f10) {
        switch (this.f1915a) {
            case 2:
                b((View) obj, f10);
                break;
            case 8:
                b((View) obj, f10);
                break;
            case 9:
                b((View) obj, f10);
                break;
            case 10:
                b((View) obj, f10);
                break;
            case 11:
                b((View) obj, f10);
                break;
            default:
                b((View) obj, f10);
                break;
        }
    }
}
