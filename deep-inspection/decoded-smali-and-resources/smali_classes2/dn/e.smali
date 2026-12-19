.class public final Ldn/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/regex/Matcher;

.field public b:Ldn/d;


# direct methods
.method public constructor <init>(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "input"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldn/e;->a:Ljava/util/regex/Matcher;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Ldn/e;->b:Ldn/d;

    if-nez v0, :cond_0

    new-instance v0, Ldn/d;

    invoke-direct {v0, p0}, Ldn/d;-><init>(Ldn/e;)V

    iput-object v0, p0, Ldn/e;->b:Ldn/d;

    :cond_0
    iget-object p0, p0, Ldn/e;->b:Ldn/d;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    return-object p0
.end method
