package f;

import android.R;
import android.content.Context;
import android.widget.ArrayAdapter;

/* JADX INFO: loaded from: classes.dex */
public final class m extends ArrayAdapter {
    public m(Context context, int i6, CharSequence[] charSequenceArr) {
        super(context, i6, R.id.text1, charSequenceArr);
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public final long getItemId(int i6) {
        return i6;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public final boolean hasStableIds() {
        return true;
    }
}
