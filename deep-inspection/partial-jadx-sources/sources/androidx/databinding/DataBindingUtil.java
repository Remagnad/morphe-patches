package androidx.databinding;

import android.R;
import android.app.Activity;
import android.support.v4.media.e;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public class DataBindingUtil {
    private static DataBinderMapper sMapper = new DataBinderMapperImpl();
    private static DataBindingComponent sDefaultComponent = null;

    private DataBindingUtil() {
    }

    public static <T extends ViewDataBinding> T bind(View view) {
        return (T) bind(view, sDefaultComponent);
    }

    private static <T extends ViewDataBinding> T bindToAddedViews(DataBindingComponent dataBindingComponent, ViewGroup viewGroup, int i6, int i10) {
        int childCount = viewGroup.getChildCount();
        int i11 = childCount - i6;
        if (i11 == 1) {
            return (T) bind(dataBindingComponent, viewGroup.getChildAt(childCount - 1), i10);
        }
        View[] viewArr = new View[i11];
        for (int i12 = 0; i12 < i11; i12++) {
            viewArr[i12] = viewGroup.getChildAt(i12 + i6);
        }
        return (T) bind(dataBindingComponent, viewArr, i10);
    }

    public static String convertBrIdToString(int i6) {
        return sMapper.convertBrIdToString(i6);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0038  */
    public static <T extends ViewDataBinding> T findBinding(View view) {
        while (view != null) {
            T t10 = (T) ViewDataBinding.getBinding(view);
            if (t10 != null) {
                return t10;
            }
            Object tag = view.getTag();
            if (tag instanceof String) {
                String str = (String) tag;
                if (str.startsWith("layout") && str.endsWith("_0")) {
                    char cCharAt = str.charAt(6);
                    int iIndexOf = str.indexOf(47, 7);
                    boolean z2 = true;
                    boolean z3 = false;
                    if (cCharAt == '/') {
                        if (iIndexOf != -1) {
                            z2 = false;
                        }
                        z3 = z2;
                    } else if (cCharAt == '-' && iIndexOf != -1) {
                        if (str.indexOf(47, iIndexOf + 1) != -1) {
                            z2 = false;
                        }
                        z3 = z2;
                    }
                    if (z3) {
                        return null;
                    }
                }
            }
            Object parent = view.getParent();
            view = parent instanceof View ? (View) parent : null;
        }
        return null;
    }

    public static <T extends ViewDataBinding> T getBinding(View view) {
        return (T) ViewDataBinding.getBinding(view);
    }

    public static DataBindingComponent getDefaultComponent() {
        return sDefaultComponent;
    }

    public static <T extends ViewDataBinding> T inflate(LayoutInflater layoutInflater, int i6, ViewGroup viewGroup, boolean z2) {
        return (T) inflate(layoutInflater, i6, viewGroup, z2, sDefaultComponent);
    }

    public static <T extends ViewDataBinding> T setContentView(Activity activity, int i6) {
        return (T) setContentView(activity, i6, sDefaultComponent);
    }

    public static void setDefaultComponent(DataBindingComponent dataBindingComponent) {
        sDefaultComponent = dataBindingComponent;
    }

    public static <T extends ViewDataBinding> T bind(View view, DataBindingComponent dataBindingComponent) {
        T t10 = (T) getBinding(view);
        if (t10 != null) {
            return t10;
        }
        Object tag = view.getTag();
        if (!(tag instanceof String)) {
            throw new IllegalArgumentException("View is not a binding layout");
        }
        int layoutId = sMapper.getLayoutId((String) tag);
        if (layoutId != 0) {
            return (T) sMapper.getDataBinder(dataBindingComponent, view, layoutId);
        }
        throw new IllegalArgumentException(e.p("View is not a binding layout. Tag: ", tag));
    }

    public static <T extends ViewDataBinding> T inflate(LayoutInflater layoutInflater, int i6, ViewGroup viewGroup, boolean z2, DataBindingComponent dataBindingComponent) {
        boolean z3 = viewGroup != null && z2;
        return z3 ? (T) bindToAddedViews(dataBindingComponent, viewGroup, z3 ? viewGroup.getChildCount() : 0, i6) : (T) bind(dataBindingComponent, layoutInflater.inflate(i6, viewGroup, z2), i6);
    }

    public static <T extends ViewDataBinding> T setContentView(Activity activity, int i6, DataBindingComponent dataBindingComponent) {
        activity.setContentView(i6);
        return (T) bindToAddedViews(dataBindingComponent, (ViewGroup) activity.getWindow().getDecorView().findViewById(R.id.content), 0, i6);
    }

    public static <T extends ViewDataBinding> T bind(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        return (T) sMapper.getDataBinder(dataBindingComponent, viewArr, i6);
    }

    public static <T extends ViewDataBinding> T bind(DataBindingComponent dataBindingComponent, View view, int i6) {
        return (T) sMapper.getDataBinder(dataBindingComponent, view, i6);
    }
}
