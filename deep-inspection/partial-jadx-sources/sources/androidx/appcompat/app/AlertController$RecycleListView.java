package androidx.appcompat.app;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.widget.ListView;

/* JADX INFO: loaded from: classes.dex */
public class AlertController$RecycleListView extends ListView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f698e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f699h;

    public AlertController$RecycleListView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.a.f8225u);
        this.f699h = typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, -1);
        this.f698e = typedArrayObtainStyledAttributes.getDimensionPixelOffset(1, -1);
    }
}
