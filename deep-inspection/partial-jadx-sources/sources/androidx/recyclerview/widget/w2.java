package androidx.recyclerview.widget;

import android.util.IntProperty;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class w2 extends IntProperty {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3498a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ w2(String str, int i6) {
        super(str);
        this.f3498a = i6;
    }

    public final Integer a(View view) {
        switch (this.f3498a) {
            case 0:
                return Integer.valueOf(view.getLeft());
            case 1:
                return Integer.valueOf(view.getTop());
            case 2:
                return Integer.valueOf(view.getRight());
            default:
                return Integer.valueOf(view.getBottom());
        }
    }

    public final void b(View view, int i6) {
        switch (this.f3498a) {
            case 0:
                view.setLeft(i6);
                break;
            case 1:
                view.setTop(i6);
                break;
            case 2:
                view.setRight(i6);
                break;
            default:
                view.setBottom(i6);
                break;
        }
    }

    @Override // android.util.Property
    public final /* bridge */ /* synthetic */ Integer get(Object obj) {
        switch (this.f3498a) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            default:
                break;
        }
        return a((View) obj);
    }

    @Override // android.util.IntProperty
    public final /* bridge */ /* synthetic */ void setValue(Object obj, int i6) {
        switch (this.f3498a) {
            case 0:
                b((View) obj, i6);
                break;
            case 1:
                b((View) obj, i6);
                break;
            case 2:
                b((View) obj, i6);
                break;
            default:
                b((View) obj, i6);
                break;
        }
    }
}
