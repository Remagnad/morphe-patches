.class public final Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$1$listener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$1$listener$1;->this$0:Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$1$listener$1;->this$0:Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->access$setHasConfigurationChanged$p(Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;Z)V

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method
