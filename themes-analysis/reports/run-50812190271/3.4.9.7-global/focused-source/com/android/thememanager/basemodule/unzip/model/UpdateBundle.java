package com.android.thememanager.basemodule.unzip.model;

import androidx.annotation.Keep;
import com.miui.miapm.block.core.MethodRecorder;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
@Keep
public class UpdateBundle {
    private String sourceDigest;
    private long sourceSize;
    private String targetDigest;
    private long targetSize;
    private List<Update> updates = new ArrayList();

    public void addUpdate(Update update) {
        MethodRecorder.i(4213);
        this.updates.add(update);
        MethodRecorder.o(4213);
    }

    public void clearUpdates() {
        MethodRecorder.i(4214);
        this.updates.clear();
        MethodRecorder.o(4214);
    }

    public String getSourceDigest() {
        MethodRecorder.i(4203);
        String str = this.sourceDigest;
        MethodRecorder.o(4203);
        return str;
    }

    public long getSourceSize() {
        MethodRecorder.i(4207);
        long j10 = this.sourceSize;
        MethodRecorder.o(4207);
        return j10;
    }

    public String getTargetDigest() {
        MethodRecorder.i(4205);
        String str = this.targetDigest;
        MethodRecorder.o(4205);
        return str;
    }

    public long getTargetSize() {
        MethodRecorder.i(4209);
        long j10 = this.targetSize;
        MethodRecorder.o(4209);
        return j10;
    }

    public List<Update> getUpdates() {
        MethodRecorder.i(4211);
        List<Update> list = this.updates;
        MethodRecorder.o(4211);
        return list;
    }

    public void setSourceDigest(String sourceDigest) {
        MethodRecorder.i(4204);
        this.sourceDigest = sourceDigest;
        MethodRecorder.o(4204);
    }

    public void setSourceSize(long sourceSize) {
        MethodRecorder.i(4208);
        this.sourceSize = sourceSize;
        MethodRecorder.o(4208);
    }

    public void setTargetDigest(String targetDigest) {
        MethodRecorder.i(4206);
        this.targetDigest = targetDigest;
        MethodRecorder.o(4206);
    }

    public void setTargetSize(long targetSize) {
        MethodRecorder.i(4210);
        this.targetSize = targetSize;
        MethodRecorder.o(4210);
    }

    public void setUpdates(List<Update> updates) {
        MethodRecorder.i(4212);
        this.updates = updates;
        MethodRecorder.o(4212);
    }
}
