.class public final Lcom/honeyspace/common/ui/window/HoneyWindowContextModule;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Module;
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/ui/window/HoneyWindowContextModule;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/ui/window/HoneyWindowContextModule;

    invoke-direct {v0}, Lcom/honeyspace/common/ui/window/HoneyWindowContextModule;-><init>()V

    sput-object v0, Lcom/honeyspace/common/ui/window/HoneyWindowContextModule;->INSTANCE:Lcom/honeyspace/common/ui/window/HoneyWindowContextModule;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final provideWindowContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 1
    .annotation runtime Ldagger/Provides;
    .end annotation

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p0, 0x7d8

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    const-string p1, "context.createWindowCont\u2026           null\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
