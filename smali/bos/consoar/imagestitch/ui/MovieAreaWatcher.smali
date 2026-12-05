.class public Lbos/consoar/imagestitch/ui/MovieAreaWatcher;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;

.field private final bar:Landroid/widget/SeekBar;

.method public constructor <init>(Landroid/widget/SeekBar;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbos/consoar/imagestitch/ui/MovieAreaWatcher;->bar:Landroid/widget/SeekBar;
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method
.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-eqz v0, :done
    :try_start
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    if-ltz v0, :done
    const/16 v1, 0x32
    if-gt v0, v1, :done
    iget-object v1, p0, Lbos/consoar/imagestitch/ui/MovieAreaWatcher;->bar:Landroid/widget/SeekBar;
    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V
    :try_end
    .catch Ljava/lang/NumberFormatException; {:try_start .. :try_end} :done
    :done
    return-void
.end method
