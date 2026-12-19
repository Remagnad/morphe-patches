package eb;

import android.view.View;
import com.honeyspace.sdk.source.action.FolderPreClickListener;

/* JADX INFO: loaded from: classes2.dex */
public final class t implements FolderPreClickListener {
    @Override // com.honeyspace.sdk.source.action.FolderPreClickListener
    public final boolean onClick(View view, int i6) {
        return FolderPreClickListener.DefaultImpls.onClick(this, view, i6);
    }
}
