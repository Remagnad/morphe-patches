package androidx.picker.widget;

import android.content.Context;
import android.content.res.TypedArray;
import androidx.picker.features.composable.ComposableStrategy;
import androidx.recyclerview.widget.LinearLayoutManager;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
public final class d extends u {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ComposableStrategy f2534u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Code duplicated, block: B:33:0x007a  */
    /* JADX WARN: Code duplicated, block: B:35:0x0026 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public d(Context context, int i6) throws Throwable {
        RuntimeException e3;
        TypedArray typedArrayObtainStyledAttributes;
        super(context, null);
        TypedArray typedArray = null;
        string = null;
        String string = null;
        this.f2774l = 0;
        try {
            typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, s1.a.f21847c, 0, 0);
            try {
                try {
                    string = typedArrayObtainStyledAttributes.getString(0);
                } catch (RuntimeException e10) {
                    e3 = e10;
                    e3.printStackTrace();
                    if (typedArrayObtainStyledAttributes != null) {
                    }
                    if (string == null) {
                        try {
                        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | NullPointerException | InvocationTargetException e11) {
                            x1.b.c(this, "used DefaultComposableStrategy");
                            String message = e11.getMessage();
                            x1.b.a(this, message == null ? "Unknown error" : message);
                            if (x1.b.f25136a) {
                                e11.printStackTrace();
                            }
                            this.f2534u = new e2.i();
                        }
                    }
                    this.f2534u = (ComposableStrategy) Class.forName(string == null ? e2.i.class.getName() : string).getConstructor(new Class[0]).newInstance(new Object[0]);
                    x1.b.a(this, "use ComposableStrategy: " + this.f2534u);
                    h();
                }
            } catch (Throwable th2) {
                th = th2;
                typedArray = typedArrayObtainStyledAttributes;
                if (typedArray != null) {
                    typedArray.recycle();
                }
                throw th;
            }
        } catch (RuntimeException e12) {
            e3 = e12;
            typedArrayObtainStyledAttributes = null;
        } catch (Throwable th3) {
            th = th3;
            if (typedArray != null) {
                typedArray.recycle();
            }
            throw th;
        }
        typedArrayObtainStyledAttributes.recycle();
        this.f2534u = (ComposableStrategy) Class.forName(string == null ? e2.i.class.getName() : string).getConstructor(new Class[0]).newInstance(new Object[0]);
        x1.b.a(this, "use ComposableStrategy: " + this.f2534u);
        h();
    }

    @Override // androidx.picker.widget.u
    public final t1.c f() {
        t1.i iVar = new t1.i(this.f2770h, this.f2534u);
        iVar.setHasStableIds(true);
        return iVar;
    }

    @Override // androidx.picker.widget.u
    public final androidx.recyclerview.widget.x1 g() {
        return new LinearLayoutManager();
    }

    @Override // androidx.picker.widget.u, x1.a
    public String getLogTag() {
        return "SeslAppPickerListView";
    }

    @Override // androidx.picker.widget.u
    public final void i(int i6, t1.h hVar) {
        while (getItemDecorationCount() > 0) {
            removeItemDecorationAt(0);
        }
        int i10 = this.f2771i;
        Context context = this.f2770h;
        addItemDecoration(new c2.d(context, i10));
        addItemDecoration(new c2.c(context));
        addItemDecoration(new c2.b(context));
        addItemDecoration(new c2.e(context, hVar));
    }
}
