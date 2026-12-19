package ce;

import com.honeyspace.ui.honeypots.tasklist.data.db.TaskLockDB;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements fe.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TaskLockDB f4552a;

    @Inject
    public b(TaskLockDB taskLockDB) {
        gi.k.m(taskLockDB, "taskLockDB");
        this.f4552a = taskLockDB;
    }
}
