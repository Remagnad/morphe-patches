package bb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPreview;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final OpenFolderPreview f3707e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i0 f3708h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public FolderItem f3709i;

    public m(Object obj, View view, OpenFolderPreview openFolderPreview) {
        super(obj, view, 1);
        this.f3707e = openFolderPreview;
    }
}
