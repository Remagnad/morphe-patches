package bb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.iconview.FolderIconView;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FolderIconView f3688e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FolderItem f3689h;

    public g(Object obj, View view, FolderIconView folderIconView) {
        super(obj, view, 8);
        this.f3688e = folderIconView;
    }

    public abstract void c(FolderItem folderItem);
}
