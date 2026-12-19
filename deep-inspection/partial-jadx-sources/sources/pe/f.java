package pe;

import android.content.Context;
import android.view.LayoutInflater;
import android.widget.PopupWindow;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.common.log.LogTag;
import com.sec.android.app.launcher.R;
import de.q;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends PopupWindow implements LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f19984j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f19985e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f19986h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final q f19987i;

    public f(Context context) {
        super(-2, -2);
        this.f19985e = context;
        this.f19986h = "TaskMenu";
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i6 = q.f8811h;
        q qVar = (q) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.task_menu_layout, null, false, DataBindingUtil.getDefaultComponent());
        k.l(qVar, "inflate(LayoutInflater.from(context))");
        this.f19987i = qVar;
        setContentView(qVar.getRoot());
        setOutsideTouchable(true);
        setFocusable(true);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19986h;
    }
}
