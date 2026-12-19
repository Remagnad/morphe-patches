package xb;

import android.content.Context;
import android.view.MotionEvent;
import androidx.appcompat.widget.f2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneyScreenManager;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f25289e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f25290h;

    @Inject
    public HoneyScreenManager honeyScreenManager;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public f2 f25291i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public MotionEvent f25292j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public um.c f25293k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final n0.f f25294l;

    @Inject
    public a(Context context) {
        gi.k.m(context, "context");
        this.f25289e = context;
        this.f25290h = "ContextPopupMenu";
        this.f25294l = new n0.f(7, this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25290h;
    }
}
