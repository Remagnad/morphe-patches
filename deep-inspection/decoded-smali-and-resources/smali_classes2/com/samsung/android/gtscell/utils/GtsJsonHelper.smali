.class public final Lcom/samsung/android/gtscell/utils/GtsJsonHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/samsung/android/gtscell/utils/GtsJsonHelper;

.field private static final JSON_VERSION:D = 1.0


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;

    invoke-direct {v0}, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;-><init>()V

    sput-object v0, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;->INSTANCE:Lcom/samsung/android/gtscell/utils/GtsJsonHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string p0, "json"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "classOfT"

    invoke-static {p2, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance p0, Lcom/google/gson/k;

    invoke-direct {p0}, Lcom/google/gson/k;-><init>()V

    invoke-virtual {p0}, Lcom/google/gson/k;->b()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/gson/k;->j:Z

    invoke-virtual {p0}, Lcom/google/gson/k;->a()Lcom/google/gson/j;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/google/gson/j;->c(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p0

    :goto_0
    instance-of p1, p0, Lmm/g;

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method public final toJson(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance p0, Lcom/google/gson/k;

    invoke-direct {p0}, Lcom/google/gson/k;-><init>()V

    invoke-virtual {p0}, Lcom/google/gson/k;->b()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/gson/k;->j:Z

    invoke-virtual {p0}, Lcom/google/gson/k;->a()Lcom/google/gson/j;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/gson/j;->g(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "builder.create().toJson(src)"

    invoke-static {p0, p1}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
