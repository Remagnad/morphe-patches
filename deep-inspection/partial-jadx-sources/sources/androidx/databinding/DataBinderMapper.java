package androidx.databinding;

import android.view.View;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class DataBinderMapper {
    public List<DataBinderMapper> collectDependencies() {
        return Collections.emptyList();
    }

    public abstract String convertBrIdToString(int i6);

    public abstract ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6);

    public abstract ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6);

    public abstract int getLayoutId(String str);
}
