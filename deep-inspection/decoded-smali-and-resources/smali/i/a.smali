.class public final Li/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Lhk/k;

.field public final b:Lhk/k;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "(?s)(.*)\\((.+)\\)(.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Li/a;->c:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lhk/k;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lhk/k;-><init>(I)V

    iput-object v0, p0, Li/a;->a:Lhk/k;

    new-instance v0, Lhk/k;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lhk/k;-><init>(I)V

    iput-object v0, p0, Li/a;->b:Lhk/k;

    return-void
.end method
