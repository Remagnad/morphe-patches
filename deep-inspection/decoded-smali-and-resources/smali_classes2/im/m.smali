.class public final Lim/m;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ljava/util/List;

.field public static final d:Lim/m;

.field public static final e:Lim/m;

.field public static final f:Lim/m;

.field public static final g:Lim/m;

.field public static final h:Lim/m;

.field public static final i:Lim/m;

.field public static final j:Lim/m;

.field public static final k:Lim/m;


# instance fields
.field public final a:Lim/l;

.field public final b:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    invoke-static {}, Lim/l;->values()[Lim/l;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    iget v5, v4, Lim/l;->e:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lim/m;

    invoke-direct {v6, v4}, Lim/m;-><init>(Lim/l;)V

    invoke-virtual {v0, v5, v6}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lim/m;

    if-nez v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Code value duplication between "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v5, Lim/m;->a:Lim/l;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " & "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lim/m;->c:Ljava/util/List;

    sget-object v0, Lim/l;->h:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->d:Lim/m;

    sget-object v0, Lim/l;->i:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->j:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->e:Lim/m;

    sget-object v0, Lim/l;->k:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->f:Lim/m;

    sget-object v0, Lim/l;->l:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->m:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->g:Lim/m;

    sget-object v0, Lim/l;->n:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->o:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->h:Lim/m;

    sget-object v0, Lim/l;->x:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->i:Lim/m;

    sget-object v0, Lim/l;->p:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->q:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->j:Lim/m;

    sget-object v0, Lim/l;->r:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->s:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->t:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->u:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    sget-object v0, Lim/l;->v:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    move-result-object v0

    sput-object v0, Lim/m;->k:Lim/m;

    sget-object v0, Lim/l;->w:Lim/l;

    invoke-virtual {v0}, Lim/l;->a()Lim/m;

    return-void
.end method

.method public constructor <init>(Lim/l;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lim/m;->a:Lim/l;

    const/4 p1, 0x0

    iput-object p1, p0, Lim/m;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lim/m;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lim/m;

    iget-object v1, p1, Lim/m;->a:Lim/l;

    iget-object v3, p0, Lim/m;->a:Lim/l;

    if-ne v3, v1, :cond_4

    iget-object p0, p0, Lim/m;->b:Ljava/lang/String;

    iget-object p1, p1, Lim/m;->b:Ljava/lang/String;

    if-nez p0, :cond_3

    if-nez p1, :cond_2

    move p0, v0

    goto :goto_0

    :cond_2
    move p0, v2

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_0
    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    move v0, v2

    :goto_1
    return v0
.end method

.method public final hashCode()I
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Lim/m;->a:Lim/l;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object p0, p0, Lim/m;->b:Ljava/lang/String;

    aput-object p0, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Status{canonicalCode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lim/m;->a:Lim/l;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lim/m;->b:Ljava/lang/String;

    const-string v1, "}"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
