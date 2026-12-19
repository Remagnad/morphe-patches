package xa;

import android.content.Context;
import android.widget.Toast;
import com.honeyspace.ui.common.R;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {
    public static void a(Context context, int i6) {
        Toast toastMakeText = Toast.makeText(context, context.getString(R.string.max_characters_available, Integer.valueOf(i6)), 0);
        toastMakeText.setGravity(17, 0, 0);
        toastMakeText.show();
    }
}
