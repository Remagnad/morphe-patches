.class public final Ldi/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lti/w;

.field public final b:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final c:Lkotlinx/coroutines/CoroutineDispatcher;


# direct methods
.method public constructor <init>(Lti/w;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "dbHelper"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "settingsDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldi/g;->a:Lti/w;

    iput-object p2, p0, Ldi/g;->b:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p3, p0, Ldi/g;->c:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method
