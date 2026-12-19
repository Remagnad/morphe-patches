package s2;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.text.TextUtils;
import android.view.ContextMenu;
import android.view.MenuItem;
import android.view.View;
import android.widget.Toast;
import androidx.preference.Preference;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class k implements View.OnCreateContextMenuListener, MenuItem.OnMenuItemClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Preference f21895e;

    public k(Preference preference) {
        this.f21895e = preference;
    }

    @Override // android.view.View.OnCreateContextMenuListener
    public final void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        Preference preference = this.f21895e;
        CharSequence charSequenceM = preference.m();
        if (!preference.K || TextUtils.isEmpty(charSequenceM)) {
            return;
        }
        contextMenu.setHeaderTitle(charSequenceM);
        contextMenu.add(0, 0, 0, R.string.copy).setOnMenuItemClickListener(this);
    }

    @Override // android.view.MenuItem.OnMenuItemClickListener
    public final boolean onMenuItemClick(MenuItem menuItem) {
        Preference preference = this.f21895e;
        ClipboardManager clipboardManager = (ClipboardManager) preference.f2972e.getSystemService("clipboard");
        CharSequence charSequenceM = preference.m();
        clipboardManager.setPrimaryClip(ClipData.newPlainText("Preference", charSequenceM));
        Context context = preference.f2972e;
        Toast.makeText(context, context.getString(R.string.preference_copied, charSequenceM), 0).show();
        return true;
    }
}
