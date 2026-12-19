package kotlinx.coroutines.selects;

import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public interface SelectBuilder<R> {

    public static final class DefaultImpls {
        public static <R, P, Q> void invoke(SelectBuilder<? super R> selectBuilder, SelectClause2<? super P, ? extends Q> selectClause2, e eVar) {
            selectBuilder.invoke(selectClause2, null, eVar);
        }
    }

    void invoke(SelectClause0 selectClause0, c cVar);

    <Q> void invoke(SelectClause1<? extends Q> selectClause1, e eVar);

    <P, Q> void invoke(SelectClause2<? super P, ? extends Q> selectClause2, P p10, e eVar);

    <P, Q> void invoke(SelectClause2<? super P, ? extends Q> selectClause2, e eVar);

    void onTimeout(long j10, c cVar);
}
