.class final Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/FloatingWidgetView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;

    invoke-direct {v0}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;->INSTANCE:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/transition/utils/ViewCache;
    .locals 0

    .line 2
    sget-object p0, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;->invoke()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object p0

    return-object p0
.end method
