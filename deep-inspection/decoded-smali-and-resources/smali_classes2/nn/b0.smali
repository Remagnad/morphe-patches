.class public final Lnn/b0;
.super Lnn/c0;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final h:J

.field public final i:Lxn/h;

.field public final j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(JLxn/f;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lnn/b0;->e:I

    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lnn/b0;->j:Ljava/lang/Object;

    iput-wide p1, p0, Lnn/b0;->h:J

    iput-object p3, p0, Lnn/b0;->i:Lxn/h;

    invoke-direct {p0}, Lnn/c0;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JLxn/q;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lnn/b0;->e:I

    .line 1
    invoke-direct {p0}, Lnn/c0;-><init>()V

    .line 2
    iput-object p1, p0, Lnn/b0;->j:Ljava/lang/Object;

    .line 3
    iput-wide p2, p0, Lnn/b0;->h:J

    .line 4
    iput-object p4, p0, Lnn/b0;->i:Lxn/h;

    return-void
.end method


# virtual methods
.method public final N()Lxn/h;
    .locals 0

    iget-object p0, p0, Lnn/b0;->i:Lxn/h;

    return-object p0
.end method
