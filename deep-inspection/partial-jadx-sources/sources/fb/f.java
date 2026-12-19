package fb;

import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final EditText f10955a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final View f10956b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f10957c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final View f10958d;

    public f(OpenFolderTitle openFolderTitle, ImageView imageView, ImageView imageView2, FastRecyclerView fastRecyclerView) {
        this.f10955a = openFolderTitle;
        this.f10956b = imageView;
        this.f10957c = imageView2;
        this.f10958d = fastRecyclerView;
    }
}
