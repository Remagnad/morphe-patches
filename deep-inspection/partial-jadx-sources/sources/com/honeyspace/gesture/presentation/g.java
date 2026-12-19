package com.honeyspace.gesture.presentation;

import android.view.View;
import androidx.lifecycle.LiveData;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6239a;

    public /* synthetic */ g(int i6) {
        this.f6239a = i6;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        switch (this.f6239a) {
            case 0:
                ((View) obj).cancelLongPress();
                break;
            case 1:
                Object obj2 = (LiveData) obj;
                if (obj2 instanceof vh.g) {
                    vh.b bVar = (vh.b) ((vh.g) obj2);
                    bVar.getClass();
                    bVar.f24561d.execute(new vh.a(bVar, 0));
                }
                break;
            default:
                vh.c cVar = (vh.c) obj;
                if (cVar != null) {
                    cVar.f24562a = null;
                }
                break;
        }
    }
}
