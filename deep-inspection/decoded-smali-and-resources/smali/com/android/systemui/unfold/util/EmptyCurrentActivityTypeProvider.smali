.class public final Lcom/android/systemui/unfold/util/EmptyCurrentActivityTypeProvider;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/unfold/util/CurrentActivityTypeProvider;


# instance fields
.field private final isHomeActivity:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/android/systemui/unfold/util/EmptyCurrentActivityTypeProvider;-><init>(Ljava/lang/Boolean;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Boolean;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/unfold/util/EmptyCurrentActivityTypeProvider;->isHomeActivity:Ljava/lang/Boolean;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Boolean;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 3
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/systemui/unfold/util/EmptyCurrentActivityTypeProvider;-><init>(Ljava/lang/Boolean;)V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/unfold/util/CurrentActivityTypeProvider$DefaultImpls;->init(Lcom/android/systemui/unfold/util/CurrentActivityTypeProvider;)V

    return-void
.end method

.method public isHomeActivity()Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/unfold/util/EmptyCurrentActivityTypeProvider;->isHomeActivity:Ljava/lang/Boolean;

    return-object p0
.end method

.method public uninit()V
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/unfold/util/CurrentActivityTypeProvider$DefaultImpls;->uninit(Lcom/android/systemui/unfold/util/CurrentActivityTypeProvider;)V

    return-void
.end method
