.class public final Lcom/honeyspace/gesture/datasource/PipSource$2$listener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/shared/system/TaskStackChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/PipSource$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/PipSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/PipSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/PipSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityPinned(Ljava/lang/String;III)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/PipSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/datasource/PipSource;->set_pipIsActive(Z)V

    return-void
.end method

.method public onActivityUnpinned()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/PipSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/datasource/PipSource;->set_pipIsActive(Z)V

    return-void
.end method
