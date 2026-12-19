package androidx.appcompat.widget;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class f3 extends Drawable.ConstantState {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1034a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f1035b;

    public /* synthetic */ f3(Drawable drawable, int i6) {
        this.f1034a = i6;
        this.f1035b = drawable;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final boolean canApplyTheme() {
        switch (this.f1034a) {
            case 2:
                return ((Drawable.ConstantState) this.f1035b).canApplyTheme();
            default:
                return super.canApplyTheme();
        }
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final int getChangingConfigurations() {
        switch (this.f1034a) {
            case 2:
                return ((Drawable.ConstantState) this.f1035b).getChangingConfigurations();
            default:
                return 0;
        }
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable() {
        int i6 = this.f1034a;
        Object obj = this.f1035b;
        switch (i6) {
            case 0:
                return (g3) obj;
            case 1:
                return (p3) obj;
            case 2:
                s3.b bVar = new s3.b(null);
                Drawable drawableNewDrawable = ((Drawable.ConstantState) obj).newDrawable();
                bVar.f21936e = drawableNewDrawable;
                drawableNewDrawable.setCallback(bVar.f21934l);
                return bVar;
            default:
                return (q6.a) obj;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f3(q6.a aVar) {
        this(aVar, 3);
        this.f1034a = 3;
    }

    public f3(Drawable.ConstantState constantState) {
        this.f1034a = 2;
        this.f1035b = constantState;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f3(g3 g3Var) {
        this(g3Var, 0);
        this.f1034a = 0;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f3(p3 p3Var) {
        this(p3Var, 1);
        this.f1034a = 1;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable(Resources resources) {
        switch (this.f1034a) {
            case 2:
                s3.b bVar = new s3.b(null);
                Drawable drawableNewDrawable = ((Drawable.ConstantState) this.f1035b).newDrawable(resources);
                bVar.f21936e = drawableNewDrawable;
                drawableNewDrawable.setCallback(bVar.f21934l);
                return bVar;
            default:
                return super.newDrawable(resources);
        }
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable(Resources resources, Resources.Theme theme) {
        switch (this.f1034a) {
            case 2:
                s3.b bVar = new s3.b(null);
                Drawable drawableNewDrawable = ((Drawable.ConstantState) this.f1035b).newDrawable(resources, theme);
                bVar.f21936e = drawableNewDrawable;
                drawableNewDrawable.setCallback(bVar.f21934l);
                return bVar;
            default:
                return super.newDrawable(resources, theme);
        }
    }
}
