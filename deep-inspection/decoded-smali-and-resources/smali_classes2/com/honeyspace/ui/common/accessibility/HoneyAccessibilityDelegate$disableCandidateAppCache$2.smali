.class final Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$disableCandidateAppCache$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/IconView;)V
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


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$disableCandidateAppCache$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
    .locals 1

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$disableCandidateAppCache$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegateSingletonEntryPoint;

    .line 3
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegateSingletonEntryPoint;

    .line 4
    invoke-interface {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegateSingletonEntryPoint;->getDisableCandidateAppCache()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$disableCandidateAppCache$2;->invoke()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    move-result-object p0

    return-object p0
.end method
