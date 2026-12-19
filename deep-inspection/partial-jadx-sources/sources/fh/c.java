package fh;

import android.util.JsonReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f11234a;

    public c(ArrayList arrayList) {
        this.f11234a = arrayList;
        arrayList.size();
        try {
            ((JsonReader) arrayList.get(0)).beginArray();
        } catch (IOException e3) {
            e3.printStackTrace();
        }
    }
}
