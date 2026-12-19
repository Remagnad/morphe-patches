package kotlinx.coroutines.scheduling;

/* JADX INFO: loaded from: classes2.dex */
public abstract class Task implements Runnable {
    public long submissionTime;
    public TaskContext taskContext;

    public Task(long j10, TaskContext taskContext) {
        this.submissionTime = j10;
        this.taskContext = taskContext;
    }

    public final int getMode() {
        return this.taskContext.getTaskMode();
    }

    public Task() {
        this(0L, TasksKt.NonBlockingContext);
    }
}
