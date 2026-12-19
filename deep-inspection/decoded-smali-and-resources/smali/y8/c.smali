.class public abstract Ly8/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final b:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;I)V
    .locals 1

    const-string v0, "generatedComponentManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly8/c;->a:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput p2, p0, Ly8/c;->b:I

    return-void
.end method


# virtual methods
.method public final a()Ly8/d;
    .locals 1

    iget-object v0, p0, Ly8/c;->a:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget p0, p0, Ly8/c;->b:I

    invoke-interface {v0, p0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Ly8/d;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "get(\n            generat\u2026int::class.java\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ly8/d;

    return-object p0
.end method
