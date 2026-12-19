package kotlinx.coroutines.flow;

/* JADX INFO: loaded from: classes2.dex */
public interface SharingStarted {
    public static final Companion Companion = Companion.$$INSTANCE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        private static final SharingStarted Eagerly = new StartedEagerly();
        private static final SharingStarted Lazily = new StartedLazily();

        private Companion() {
        }

        public static /* synthetic */ SharingStarted WhileSubscribed$default(Companion companion, long j10, long j11, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                j10 = 0;
            }
            if ((i6 & 2) != 0) {
                j11 = Long.MAX_VALUE;
            }
            return companion.WhileSubscribed(j10, j11);
        }

        public final SharingStarted WhileSubscribed(long j10, long j11) {
            return new StartedWhileSubscribed(j10, j11);
        }

        public final SharingStarted getEagerly() {
            return Eagerly;
        }

        public final SharingStarted getLazily() {
            return Lazily;
        }
    }

    Flow<SharingCommand> command(StateFlow<Integer> stateFlow);
}
