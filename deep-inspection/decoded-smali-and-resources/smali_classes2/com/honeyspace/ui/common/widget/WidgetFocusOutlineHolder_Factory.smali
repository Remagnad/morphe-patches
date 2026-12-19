.class public final Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder_Factory$InstanceHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder_Factory;
    .locals 1

    invoke-static {}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder_Factory$InstanceHolder;->a()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder_Factory;

    move-result-object v0

    return-object v0
.end method

.method public static newInstance()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;
    .locals 0

    .line 2
    invoke-static {}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder_Factory;->newInstance()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder_Factory;->get()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    move-result-object p0

    return-object p0
.end method
