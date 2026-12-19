package kotlinx.coroutines.flow;

import an.c;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.BroadcastChannel;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.channels.ReceiveChannel;
import mm.n;
import nm.r;
import um.a;
import um.e;
import um.f;
import um.g;
import um.h;
import um.i;
import um.j;

/* JADX INFO: loaded from: classes2.dex */
public final class FlowKt {
    public static final String DEFAULT_CONCURRENCY_PROPERTY_NAME = "kotlinx.coroutines.flow.defaultConcurrency";

    public static final Flow<Integer> asFlow(c cVar) {
        return FlowKt__BuildersKt.asFlow(cVar);
    }

    public static final <T> SharedFlow<T> asSharedFlow(MutableSharedFlow<T> mutableSharedFlow) {
        return FlowKt__ShareKt.asSharedFlow(mutableSharedFlow);
    }

    public static final <T> StateFlow<T> asStateFlow(MutableStateFlow<T> mutableStateFlow) {
        return FlowKt__ShareKt.asStateFlow(mutableStateFlow);
    }

    public static final <T> Flow<T> cache(Flow<? extends T> flow) {
        return FlowKt__MigrationKt.cache(flow);
    }

    public static final <T> Flow<T> callbackFlow(e eVar) {
        return FlowKt__BuildersKt.callbackFlow(eVar);
    }

    public static final <T> Flow<T> cancellable(Flow<? extends T> flow) {
        return FlowKt__ContextKt.cancellable(flow);
    }

    /* JADX INFO: renamed from: catch, reason: not valid java name */
    public static final <T> Flow<T> m227catch(Flow<? extends T> flow, f fVar) {
        return FlowKt__ErrorsKt.m234catch(flow, fVar);
    }

    public static final <T> Object catchImpl(Flow<? extends T> flow, FlowCollector<? super T> flowCollector, Continuation<? super Throwable> continuation) {
        return FlowKt__ErrorsKt.catchImpl(flow, flowCollector, continuation);
    }

    public static final <T> Flow<T> channelFlow(e eVar) {
        return FlowKt__BuildersKt.channelFlow(eVar);
    }

    public static final Object collect(Flow<?> flow, Continuation<? super n> continuation) {
        return FlowKt__CollectKt.collect(flow, continuation);
    }

    public static final <T> Object collectIndexed(Flow<? extends T> flow, f fVar, Continuation<? super n> continuation) {
        return FlowKt__CollectKt.collectIndexed(flow, fVar, continuation);
    }

    public static final <T> Object collectLatest(Flow<? extends T> flow, e eVar, Continuation<? super n> continuation) {
        return FlowKt__CollectKt.collectLatest(flow, eVar, continuation);
    }

    public static final <T> Object collectWhile(Flow<? extends T> flow, e eVar, Continuation<? super n> continuation) {
        return FlowKt__LimitKt.collectWhile(flow, eVar, continuation);
    }

    public static final <T1, T2, T3, T4, T5, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, Flow<? extends T5> flow5, i iVar) {
        return FlowKt__MigrationKt.combineLatest(flow, flow2, flow3, flow4, flow5, iVar);
    }

    public static final <T, R> Flow<R> compose(Flow<? extends T> flow, um.c cVar) {
        return FlowKt__MigrationKt.compose(flow, cVar);
    }

    public static final <T, R> Flow<R> concatMap(Flow<? extends T> flow, um.c cVar) {
        return FlowKt__MigrationKt.concatMap(flow, cVar);
    }

    public static final <T> Flow<T> concatWith(Flow<? extends T> flow, T t10) {
        return FlowKt__MigrationKt.concatWith(flow, t10);
    }

    public static final <T> Flow<T> conflate(Flow<? extends T> flow) {
        return FlowKt__ContextKt.conflate(flow);
    }

    public static final <T> Flow<T> consumeAsFlow(ReceiveChannel<? extends T> receiveChannel) {
        return FlowKt__ChannelsKt.consumeAsFlow(receiveChannel);
    }

    public static final <T> Object count(Flow<? extends T> flow, Continuation<? super Integer> continuation) {
        return FlowKt__CountKt.count(flow, continuation);
    }

    public static final <T> Flow<T> debounce(Flow<? extends T> flow, long j10) {
        return FlowKt__DelayKt.debounce(flow, j10);
    }

    /* JADX INFO: renamed from: debounce-HG0u8IE, reason: not valid java name */
    public static final <T> Flow<T> m228debounceHG0u8IE(Flow<? extends T> flow, long j10) {
        return FlowKt__DelayKt.m230debounceHG0u8IE(flow, j10);
    }

    public static final <T> Flow<T> debounceDuration(Flow<? extends T> flow, um.c cVar) {
        return FlowKt__DelayKt.debounceDuration(flow, cVar);
    }

    public static final <T> Flow<T> delayEach(Flow<? extends T> flow, long j10) {
        return FlowKt__MigrationKt.delayEach(flow, j10);
    }

    public static final <T> Flow<T> delayFlow(Flow<? extends T> flow, long j10) {
        return FlowKt__MigrationKt.delayFlow(flow, j10);
    }

    public static final <T> Flow<T> distinctUntilChanged(Flow<? extends T> flow) {
        return FlowKt__DistinctKt.distinctUntilChanged(flow);
    }

    public static final <T, K> Flow<T> distinctUntilChangedBy(Flow<? extends T> flow, um.c cVar) {
        return FlowKt__DistinctKt.distinctUntilChangedBy(flow, cVar);
    }

    public static final <T> Flow<T> drop(Flow<? extends T> flow, int i6) {
        return FlowKt__LimitKt.drop(flow, i6);
    }

    public static final <T> Flow<T> dropWhile(Flow<? extends T> flow, e eVar) {
        return FlowKt__LimitKt.dropWhile(flow, eVar);
    }

    public static final <T> Object emitAll(FlowCollector<? super T> flowCollector, ReceiveChannel<? extends T> receiveChannel, Continuation<? super n> continuation) {
        return FlowKt__ChannelsKt.emitAll(flowCollector, receiveChannel, continuation);
    }

    public static final <T> Flow<T> emptyFlow() {
        return FlowKt__BuildersKt.emptyFlow();
    }

    public static final void ensureActive(FlowCollector<?> flowCollector) {
        FlowKt__EmittersKt.ensureActive(flowCollector);
    }

    public static final <T> Flow<T> filter(Flow<? extends T> flow, e eVar) {
        return FlowKt__TransformKt.filter(flow, eVar);
    }

    public static final <T> Flow<T> filterNot(Flow<? extends T> flow, e eVar) {
        return FlowKt__TransformKt.filterNot(flow, eVar);
    }

    public static final <T> Flow<T> filterNotNull(Flow<? extends T> flow) {
        return FlowKt__TransformKt.filterNotNull(flow);
    }

    public static final <T> Object first(Flow<? extends T> flow, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.first(flow, continuation);
    }

    public static final <T> Object firstOrNull(Flow<? extends T> flow, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.firstOrNull(flow, continuation);
    }

    public static final ReceiveChannel<n> fixedPeriodTicker(CoroutineScope coroutineScope, long j10, long j11) {
        return FlowKt__DelayKt.fixedPeriodTicker(coroutineScope, j10, j11);
    }

    public static final <T, R> Flow<R> flatMap(Flow<? extends T> flow, e eVar) {
        return FlowKt__MigrationKt.flatMap(flow, eVar);
    }

    public static final <T, R> Flow<R> flatMapConcat(Flow<? extends T> flow, e eVar) {
        return FlowKt__MergeKt.flatMapConcat(flow, eVar);
    }

    public static final <T, R> Flow<R> flatMapLatest(Flow<? extends T> flow, e eVar) {
        return FlowKt__MergeKt.flatMapLatest(flow, eVar);
    }

    public static final <T, R> Flow<R> flatMapMerge(Flow<? extends T> flow, int i6, e eVar) {
        return FlowKt__MergeKt.flatMapMerge(flow, i6, eVar);
    }

    public static final <T> Flow<T> flatten(Flow<? extends Flow<? extends T>> flow) {
        return FlowKt__MigrationKt.flatten(flow);
    }

    public static final <T> Flow<T> flattenConcat(Flow<? extends Flow<? extends T>> flow) {
        return FlowKt__MergeKt.flattenConcat(flow);
    }

    public static final <T> Flow<T> flattenMerge(Flow<? extends Flow<? extends T>> flow, int i6) {
        return FlowKt__MergeKt.flattenMerge(flow, i6);
    }

    public static final <T> Flow<T> flow(e eVar) {
        return FlowKt__BuildersKt.flow(eVar);
    }

    public static final <T1, T2, R> Flow<R> flowCombine(Flow<? extends T1> flow, Flow<? extends T2> flow2, f fVar) {
        return FlowKt__ZipKt.flowCombine(flow, flow2, fVar);
    }

    public static final <T1, T2, R> Flow<R> flowCombineTransform(Flow<? extends T1> flow, Flow<? extends T2> flow2, g gVar) {
        return FlowKt__ZipKt.flowCombineTransform(flow, flow2, gVar);
    }

    public static final <T> Flow<T> flowOf(T t10) {
        return FlowKt__BuildersKt.flowOf(t10);
    }

    public static final <T> Flow<T> flowOn(Flow<? extends T> flow, CoroutineContext coroutineContext) {
        return FlowKt__ContextKt.flowOn(flow, coroutineContext);
    }

    public static final <T, R> Object fold(Flow<? extends T> flow, R r10, f fVar, Continuation<? super R> continuation) {
        return FlowKt__ReduceKt.fold(flow, r10, fVar, continuation);
    }

    public static final <T> void forEach(Flow<? extends T> flow, e eVar) {
        FlowKt__MigrationKt.forEach(flow, eVar);
    }

    public static final int getDEFAULT_CONCURRENCY() {
        return FlowKt__MergeKt.getDEFAULT_CONCURRENCY();
    }

    public static final <T> Object last(Flow<? extends T> flow, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.last(flow, continuation);
    }

    public static final <T> Object lastOrNull(Flow<? extends T> flow, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.lastOrNull(flow, continuation);
    }

    public static final <T> Job launchIn(Flow<? extends T> flow, CoroutineScope coroutineScope) {
        return FlowKt__CollectKt.launchIn(flow, coroutineScope);
    }

    public static final <T, R> Flow<R> map(Flow<? extends T> flow, e eVar) {
        return FlowKt__TransformKt.map(flow, eVar);
    }

    public static final <T, R> Flow<R> mapLatest(Flow<? extends T> flow, e eVar) {
        return FlowKt__MergeKt.mapLatest(flow, eVar);
    }

    public static final <T, R> Flow<R> mapNotNull(Flow<? extends T> flow, e eVar) {
        return FlowKt__TransformKt.mapNotNull(flow, eVar);
    }

    public static final <T> Flow<T> merge(Iterable<? extends Flow<? extends T>> iterable) {
        return FlowKt__MergeKt.merge(iterable);
    }

    public static final Void noImpl() {
        return FlowKt__MigrationKt.noImpl();
    }

    public static final <T> Flow<T> observeOn(Flow<? extends T> flow, CoroutineContext coroutineContext) {
        return FlowKt__MigrationKt.observeOn(flow, coroutineContext);
    }

    public static final <T> Flow<T> onCompletion(Flow<? extends T> flow, f fVar) {
        return FlowKt__EmittersKt.onCompletion(flow, fVar);
    }

    public static final <T> Flow<T> onEach(Flow<? extends T> flow, e eVar) {
        return FlowKt__TransformKt.onEach(flow, eVar);
    }

    public static final <T> Flow<T> onEmpty(Flow<? extends T> flow, e eVar) {
        return FlowKt__EmittersKt.onEmpty(flow, eVar);
    }

    public static final <T> Flow<T> onErrorResume(Flow<? extends T> flow, Flow<? extends T> flow2) {
        return FlowKt__MigrationKt.onErrorResume(flow, flow2);
    }

    public static final <T> Flow<T> onErrorResumeNext(Flow<? extends T> flow, Flow<? extends T> flow2) {
        return FlowKt__MigrationKt.onErrorResumeNext(flow, flow2);
    }

    public static final <T> Flow<T> onErrorReturn(Flow<? extends T> flow, T t10) {
        return FlowKt__MigrationKt.onErrorReturn(flow, t10);
    }

    public static final <T> Flow<T> onStart(Flow<? extends T> flow, e eVar) {
        return FlowKt__EmittersKt.onStart(flow, eVar);
    }

    public static final <T> SharedFlow<T> onSubscription(SharedFlow<? extends T> sharedFlow, e eVar) {
        return FlowKt__ShareKt.onSubscription(sharedFlow, eVar);
    }

    public static final <T> ReceiveChannel<T> produceIn(Flow<? extends T> flow, CoroutineScope coroutineScope) {
        return FlowKt__ChannelsKt.produceIn(flow, coroutineScope);
    }

    public static final <T> Flow<T> publish(Flow<? extends T> flow) {
        return FlowKt__MigrationKt.publish(flow);
    }

    public static final <T> Flow<T> publishOn(Flow<? extends T> flow, CoroutineContext coroutineContext) {
        return FlowKt__MigrationKt.publishOn(flow, coroutineContext);
    }

    public static final <T> Flow<T> receiveAsFlow(ReceiveChannel<? extends T> receiveChannel) {
        return FlowKt__ChannelsKt.receiveAsFlow(receiveChannel);
    }

    public static final <S, T extends S> Object reduce(Flow<? extends T> flow, f fVar, Continuation<? super S> continuation) {
        return FlowKt__ReduceKt.reduce(flow, fVar, continuation);
    }

    public static final <T> Flow<T> replay(Flow<? extends T> flow) {
        return FlowKt__MigrationKt.replay(flow);
    }

    public static final <T> Flow<T> retry(Flow<? extends T> flow, long j10, e eVar) {
        return FlowKt__ErrorsKt.retry(flow, j10, eVar);
    }

    public static final <T> Flow<T> retryWhen(Flow<? extends T> flow, g gVar) {
        return FlowKt__ErrorsKt.retryWhen(flow, gVar);
    }

    public static final <T, R> Flow<R> runningFold(Flow<? extends T> flow, R r10, f fVar) {
        return FlowKt__TransformKt.runningFold(flow, r10, fVar);
    }

    public static final <T> Flow<T> runningReduce(Flow<? extends T> flow, f fVar) {
        return FlowKt__TransformKt.runningReduce(flow, fVar);
    }

    public static final <T> Flow<T> sample(Flow<? extends T> flow, long j10) {
        return FlowKt__DelayKt.sample(flow, j10);
    }

    /* JADX INFO: renamed from: sample-HG0u8IE, reason: not valid java name */
    public static final <T> Flow<T> m229sampleHG0u8IE(Flow<? extends T> flow, long j10) {
        return FlowKt__DelayKt.m231sampleHG0u8IE(flow, j10);
    }

    public static final <T, R> Flow<R> scan(Flow<? extends T> flow, R r10, f fVar) {
        return FlowKt__TransformKt.scan(flow, r10, fVar);
    }

    public static final <T, R> Flow<R> scanFold(Flow<? extends T> flow, R r10, f fVar) {
        return FlowKt__MigrationKt.scanFold(flow, r10, fVar);
    }

    public static final <T> Flow<T> scanReduce(Flow<? extends T> flow, f fVar) {
        return FlowKt__MigrationKt.scanReduce(flow, fVar);
    }

    public static final <T> SharedFlow<T> shareIn(Flow<? extends T> flow, CoroutineScope coroutineScope, SharingStarted sharingStarted, int i6) {
        return FlowKt__ShareKt.shareIn(flow, coroutineScope, sharingStarted, i6);
    }

    public static final <T> Object single(Flow<? extends T> flow, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.single(flow, continuation);
    }

    public static final <T> Object singleOrNull(Flow<? extends T> flow, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.singleOrNull(flow, continuation);
    }

    public static final <T> Flow<T> skip(Flow<? extends T> flow, int i6) {
        return FlowKt__MigrationKt.skip(flow, i6);
    }

    public static final <T> Flow<T> startWith(Flow<? extends T> flow, T t10) {
        return FlowKt__MigrationKt.startWith(flow, t10);
    }

    public static final <T> Object stateIn(Flow<? extends T> flow, CoroutineScope coroutineScope, Continuation<? super StateFlow<? extends T>> continuation) {
        return FlowKt__ShareKt.stateIn(flow, coroutineScope, continuation);
    }

    public static final <T> void subscribe(Flow<? extends T> flow) {
        FlowKt__MigrationKt.subscribe(flow);
    }

    public static final <T> Flow<T> subscribeOn(Flow<? extends T> flow, CoroutineContext coroutineContext) {
        return FlowKt__MigrationKt.subscribeOn(flow, coroutineContext);
    }

    public static final <T, R> Flow<R> switchMap(Flow<? extends T> flow, e eVar) {
        return FlowKt__MigrationKt.switchMap(flow, eVar);
    }

    public static final <T> Flow<T> take(Flow<? extends T> flow, int i6) {
        return FlowKt__LimitKt.take(flow, i6);
    }

    public static final <T> Flow<T> takeWhile(Flow<? extends T> flow, e eVar) {
        return FlowKt__LimitKt.takeWhile(flow, eVar);
    }

    public static final <T, C extends Collection<? super T>> Object toCollection(Flow<? extends T> flow, C c3, Continuation<? super C> continuation) {
        return FlowKt__CollectionKt.toCollection(flow, c3, continuation);
    }

    public static final <T> Object toList(Flow<? extends T> flow, List<T> list, Continuation<? super List<? extends T>> continuation) {
        return FlowKt__CollectionKt.toList(flow, list, continuation);
    }

    public static final <T> Object toSet(Flow<? extends T> flow, Set<T> set, Continuation<? super Set<? extends T>> continuation) {
        return FlowKt__CollectionKt.toSet(flow, set, continuation);
    }

    public static final <T, R> Flow<R> transform(Flow<? extends T> flow, f fVar) {
        return FlowKt__EmittersKt.transform(flow, fVar);
    }

    public static final <T, R> Flow<R> transformLatest(Flow<? extends T> flow, f fVar) {
        return FlowKt__MergeKt.transformLatest(flow, fVar);
    }

    public static final <T, R> Flow<R> transformWhile(Flow<? extends T> flow, f fVar) {
        return FlowKt__LimitKt.transformWhile(flow, fVar);
    }

    public static final <T, R> Flow<R> unsafeTransform(Flow<? extends T> flow, f fVar) {
        return FlowKt__EmittersKt.unsafeTransform(flow, fVar);
    }

    public static final <T> Flow<r> withIndex(Flow<? extends T> flow) {
        return FlowKt__TransformKt.withIndex(flow);
    }

    public static final <T1, T2, R> Flow<R> zip(Flow<? extends T1> flow, Flow<? extends T2> flow2, f fVar) {
        return FlowKt__ZipKt.zip(flow, flow2, fVar);
    }

    public static final Flow<Long> asFlow(an.f fVar) {
        return FlowKt__BuildersKt.asFlow(fVar);
    }

    public static final <T> Flow<T> buffer(Flow<? extends T> flow, int i6, BufferOverflow bufferOverflow) {
        return FlowKt__ContextKt.buffer(flow, i6, bufferOverflow);
    }

    public static final <T1, T2, T3, T4, T5, R> Flow<R> combine(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, Flow<? extends T5> flow5, i iVar) {
        return FlowKt__ZipKt.combine(flow, flow2, flow3, flow4, flow5, iVar);
    }

    public static final <T1, T2, T3, T4, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, h hVar) {
        return FlowKt__MigrationKt.combineLatest(flow, flow2, flow3, flow4, hVar);
    }

    public static final <T1, T2, T3, T4, T5, R> Flow<R> combineTransform(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, Flow<? extends T5> flow5, j jVar) {
        return FlowKt__ZipKt.combineTransform(flow, flow2, flow3, flow4, flow5, jVar);
    }

    public static final <T> Flow<T> concatWith(Flow<? extends T> flow, Flow<? extends T> flow2) {
        return FlowKt__MigrationKt.concatWith((Flow) flow, (Flow) flow2);
    }

    public static final <T> Object count(Flow<? extends T> flow, e eVar, Continuation<? super Integer> continuation) {
        return FlowKt__CountKt.count(flow, eVar, continuation);
    }

    public static final <T> Flow<T> debounce(Flow<? extends T> flow, um.c cVar) {
        return FlowKt__DelayKt.debounce(flow, cVar);
    }

    public static final <T> Flow<T> distinctUntilChanged(Flow<? extends T> flow, e eVar) {
        return FlowKt__DistinctKt.distinctUntilChanged(flow, eVar);
    }

    public static final <T> Object emitAll(FlowCollector<? super T> flowCollector, Flow<? extends T> flow, Continuation<? super n> continuation) {
        return FlowKt__CollectKt.emitAll(flowCollector, flow, continuation);
    }

    public static final <T> Object first(Flow<? extends T> flow, e eVar, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.first(flow, eVar, continuation);
    }

    public static final <T> Object firstOrNull(Flow<? extends T> flow, e eVar, Continuation<? super T> continuation) {
        return FlowKt__ReduceKt.firstOrNull(flow, eVar, continuation);
    }

    public static final <T> Flow<T> flowOf(T... tArr) {
        return FlowKt__BuildersKt.flowOf((Object[]) tArr);
    }

    public static final <T> Flow<T> merge(Flow<? extends Flow<? extends T>> flow) {
        return FlowKt__MigrationKt.merge(flow);
    }

    public static final <T> Flow<T> onErrorReturn(Flow<? extends T> flow, T t10, um.c cVar) {
        return FlowKt__MigrationKt.onErrorReturn(flow, t10, cVar);
    }

    public static final <T> Flow<T> publish(Flow<? extends T> flow, int i6) {
        return FlowKt__MigrationKt.publish(flow, i6);
    }

    public static final <T> Flow<T> replay(Flow<? extends T> flow, int i6) {
        return FlowKt__MigrationKt.replay(flow, i6);
    }

    public static final <T> Flow<T> startWith(Flow<? extends T> flow, Flow<? extends T> flow2) {
        return FlowKt__MigrationKt.startWith((Flow) flow, (Flow) flow2);
    }

    public static final <T> StateFlow<T> stateIn(Flow<? extends T> flow, CoroutineScope coroutineScope, SharingStarted sharingStarted, T t10) {
        return FlowKt__ShareKt.stateIn(flow, coroutineScope, sharingStarted, t10);
    }

    public static final <T> void subscribe(Flow<? extends T> flow, e eVar) {
        FlowKt__MigrationKt.subscribe(flow, eVar);
    }

    public static final <T> Flow<T> asFlow(cn.j jVar) {
        return FlowKt__BuildersKt.asFlow(jVar);
    }

    public static final <T1, T2, T3, T4, R> Flow<R> combine(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, h hVar) {
        return FlowKt__ZipKt.combine(flow, flow2, flow3, flow4, hVar);
    }

    public static final <T1, T2, T3, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, g gVar) {
        return FlowKt__MigrationKt.combineLatest(flow, flow2, flow3, gVar);
    }

    public static final <T1, T2, T3, T4, R> Flow<R> combineTransform(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, i iVar) {
        return FlowKt__ZipKt.combineTransform(flow, flow2, flow3, flow4, iVar);
    }

    public static final <T> Flow<T> merge(Flow<? extends T>... flowArr) {
        return FlowKt__MergeKt.merge(flowArr);
    }

    public static final <T> void subscribe(Flow<? extends T> flow, e eVar, e eVar2) {
        FlowKt__MigrationKt.subscribe(flow, eVar, eVar2);
    }

    public static final <T> Flow<T> asFlow(Iterable<? extends T> iterable) {
        return FlowKt__BuildersKt.asFlow(iterable);
    }

    public static final <T1, T2, T3, R> Flow<R> combine(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, g gVar) {
        return FlowKt__ZipKt.combine(flow, flow2, flow3, gVar);
    }

    public static final <T1, T2, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, f fVar) {
        return FlowKt__MigrationKt.combineLatest(flow, flow2, fVar);
    }

    public static final <T1, T2, T3, R> Flow<R> combineTransform(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, h hVar) {
        return FlowKt__ZipKt.combineTransform(flow, flow2, flow3, hVar);
    }

    public static final <T> Flow<T> asFlow(Iterator<? extends T> it) {
        return FlowKt__BuildersKt.asFlow(it);
    }

    public static final <T1, T2, R> Flow<R> combine(Flow<? extends T1> flow, Flow<? extends T2> flow2, f fVar) {
        return FlowKt__ZipKt.combine(flow, flow2, fVar);
    }

    public static final <T1, T2, R> Flow<R> combineTransform(Flow<? extends T1> flow, Flow<? extends T2> flow2, g gVar) {
        return FlowKt__ZipKt.combineTransform(flow, flow2, gVar);
    }

    public static final <T> Flow<T> asFlow(BroadcastChannel<T> broadcastChannel) {
        return FlowKt__ChannelsKt.asFlow(broadcastChannel);
    }

    public static final <T> Flow<T> asFlow(a aVar) {
        return FlowKt__BuildersKt.asFlow(aVar);
    }

    public static final <T> Flow<T> asFlow(um.c cVar) {
        return FlowKt__BuildersKt.asFlow(cVar);
    }

    public static final Flow<Integer> asFlow(int[] iArr) {
        return FlowKt__BuildersKt.asFlow(iArr);
    }

    public static final Flow<Long> asFlow(long[] jArr) {
        return FlowKt__BuildersKt.asFlow(jArr);
    }

    public static final <T> Flow<T> asFlow(T[] tArr) {
        return FlowKt__BuildersKt.asFlow(tArr);
    }
}
