.class public final Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field


# instance fields
.field private final _assistantAvailable$delegate:Lxm/d;

.field private final _spayWidth$delegate:Lxm/d;

.field private final _systemUiFlags$delegate:Lxm/d;

.field private final overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/m;

    const-class v2, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    const-string v3, "_systemUiFlags"

    const-string v4, "get_systemUiFlags()J"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v3, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/m;

    const-string v3, "_assistantAvailable"

    const-string v4, "get_assistantAvailable()Z"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/m;

    const-string v3, "_spayWidth"

    const-string v4, "get_spayWidth()I"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->$$delegatedProperties:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/OverviewEventSource;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    const-string p2, "SystemUiRepository"

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->tag:Ljava/lang/String;

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-instance v0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$1;

    invoke-direct {v0, p2, p0}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$1;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_systemUiFlags$delegate:Lxm/d;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$2;

    invoke-direct {v0, p2, p0}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$2;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_assistantAvailable$delegate:Lxm/d;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$3;

    invoke-direct {v0, p2, p0}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$3;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_spayWidth$delegate:Lxm/d;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$1;

    const/4 p2, 0x0

    invoke-direct {v4, p0, p2}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$1;-><init>(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$asStateString(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;J)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->asStateString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getOverviewEventSource$p(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)Lcom/honeyspace/sdk/source/OverviewEventSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    return-object p0
.end method

.method public static final synthetic access$set_assistantAvailable(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->set_assistantAvailable(Z)V

    return-void
.end method

.method public static final synthetic access$set_spayWidth(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->set_spayWidth(I)V

    return-void
.end method

.method public static final synthetic access$set_systemUiFlags(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->set_systemUiFlags(J)V

    return-void
.end method

.method private final asStateString(J)Ljava/lang/String;
    .locals 0

    invoke-static {p1, p2}, Lcom/android/systemui/shared/system/QuickStepContract;->getSystemUiStateString(J)Ljava/lang/String;

    move-result-object p0

    const-string p1, "getSystemUiStateString(this)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "\\|+"

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    const-string p2, "compile(pattern)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "|"

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "nativePattern.matcher(in\u2026).replaceAll(replacement)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final get_assistantAvailable()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_assistantAvailable$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final get_spayWidth()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_spayWidth$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final get_systemUiFlags()J
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_systemUiFlags$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private final set_assistantAvailable(Z)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_assistantAvailable$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method

.method private final set_spayWidth(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_spayWidth$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method

.method private final set_systemUiFlags(J)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->_systemUiFlags$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final getAssistantAvailable()Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->get_assistantAvailable()Z

    move-result p0

    return p0
.end method

.method public final getSpayWidth()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->get_spayWidth()I

    move-result p0

    return p0
.end method

.method public final getSystemUiFlags()J
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->get_systemUiFlags()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->tag:Ljava/lang/String;

    return-object p0
.end method
