Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153404;
	b=u8gWFQ/YdrCOzSwzfq+yyaAx3QT8uyzVgKYfFCUSpz1ELsOtS2GKWg5nQ2h4vQVcIZD/
	 J65bda+DxJ5LddKJiNCw3NoGj5MB8n7WSYLCrGkErAxPzaskB5MD7q0Hmebx6aKZ6GkJL
	 HTvMwIw5Jw9Y/779B7QN+JWXnBOCLghj+XMGNGP1e4CX2FR16jS3yQC7+Krj53In/XgyF
	 aRViqskNwyLq/yFwaVj5MGyWx+EDwBEzka9ya6rwwK5Pp+HYX6exCmuTUIDRhvUZh9k/J
	 CDFVmhxIrURDd1ljj765ymjqVXqTOWH4UieqaeyUU7QwY++kxG3ljDBE++p5aqcJiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153404;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=CjV/oyQ1b+hylrovKqdLdOjvPxxU7wrvOZef4FI36lA=;
	b=e6AJ6/FtneCxSJS54NS+ZLoc08sb4XEnLmHxjsrH1ILIWMH53ecUcI4Aak4Ym81+9X80
	 FCb/uE46+VtKDojpEOo05rsyl1I+03t0fY7eMb6u7zTlqfZ8lMsA4vbaHOiX7Ua+aKWSw
	 gdvhJUnmfyhvdrIxP3Buwx9dlxX9OXf+gx7oKZAAsJ0FAsEU9W2bXChT70SEKYOsD1NRW
	 yk7wwOtcykgDVCcrEBSSDYHKUIG+c8q6qThJS4pVLwgW6oFv+EuHoI+70V5c+YEY9beLC
	 2uaOpLc0QKuzgRYwmGFwx2BegdVpQnY5Fx+OlbbtVoO5nSwtgjpheB5jEMHDPp+5T8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sverdlin.org;
	spf=pass smtp.mailfrom=sverdlin.org;
	dkim=pass header.d=sverdlin.org header.i=@sverdlin.org header.a=rsa-sha256 header.s=purelymail3 header.b=q3bVs55B;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=pMcOlhej;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD47B606A68F
	for <dmaengine@vger.kernel.org>; Tue,  1 Dec 2026 19:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD47B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sverdlin.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sverdlin.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sverdlin.org header.i=@sverdlin.org header.a=rsa-sha256 header.s=purelymail3 header.b=q3bVs55B;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=pMcOlhej
DKIM-Signature: a=rsa-sha256; b=q3bVs55BVYqtsNuecc6oN7la0W/waZfEOH8qTAP4iLu+LB1D1izsdzvpowFUQXJ104Jc6JwMaflmfJvWLvJCCBTfIHKcQE78hmh6WZyjap+PtPkY8ZBnGzmEpejAWSoAjlancCI1D3rMpZDbLJjbKVZshaZKkraSfZfteafURsl2MM0UMiU3ANNElW+kZdJHKdW6HMaMcQV7vvpF9/495AdnuJr8rSBPjsE1r0RjyFh0/Ef0n//PKBZh7766m2Y4wA7iBqEcxTol/bTr++1BvD2uZoxnFYc4sOuo8Aa+w0eOrqL3B8WWj0duIzwLJchf8XXl/29lOjrLvfDsZfiX1Q==; s=purelymail3; d=sverdlin.org; v=1; bh=CjV/oyQ1b+hylrovKqdLdOjvPxxU7wrvOZef4FI36lA=; h=Received:Message-ID:Subject:From:To:Date;
DKIM-Signature: a=rsa-sha256; b=pMcOlhej4mrW5n736dAL5TPDI23qXEeSqvybUKge8BZ51XhX6bJoCQmBs39pVKnwgeyGkT4e6jS4O+U/rXLBOsGIBpARSheF8g+q6quJqmyF59cNWvbVUNlc8E2fqX++g8QWPaotxpcZWUeSqMeTgWGZT8PGT38W9XJhGemrp0+Mfc2YKaALsFW6ZWOBte9N9xvceuxC6r0+TsdPfDk5cK9k0VVSH+VlCXyN4B4eBnbI7FVl6tXYMtN9bnOPpVTdLa7zljXXeZ3yzC8YZK/B6AdGGQkwLQseWxX5EVZ5zX855lbuSctxBIQUIRWLKBGOTTS070YAG4nRQq5c8MwzKw==; s=purelymail3; d=purelymail.com; v=1; bh=CjV/oyQ1b+hylrovKqdLdOjvPxxU7wrvOZef4FI36lA=; h=Feedback-ID:Received:Message-ID:Subject:From:To:Date;
Feedback-ID: 815097:39668:null:purelymail
X-Pm-Original-To: dmaengine@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -655389082;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 01 Dec 2026 19:29:34 +0000 (UTC)
Message-ID: <2d752221467ece6808fb9bed691ac3666aad5b26.camel@sverdlin.org>
Subject: Re: [PATCH] dmaengine: ep93xx: Withdraw the DMA providers on removal
From: Alexander Sverdlin <alex@sverdlin.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, vkoul@kernel.org, 
	nikita.shubin@maquefel.me, arnd@arndb.de
Cc: Frank.Li@kernel.org, dmaengine@vger.kernel.org,
 liguangshuo@mail.sdu.edu.cn
Date: Tue, 01 Dec 2026 20:29:21 +0100
In-Reply-To: <20261128110227.875382-1-202300460064@mail.sdu.edu.cn>
References: <20261128110227.875382-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tian!

On Sat, 2026-11-28 at 19:02 +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>=20
> The OF controller and DMA engine are still registered when devres
> releases their channel data. Manage both registrations so the OF
> controller is withdrawn first, followed by the DMA engine.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 2e7f55ce4302 ("dmaengine: cirrus: Convert to DT for Cirrus EP93xx"=
)
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The patch looks correct to me (even though it fixes only the case
of non-existing consumers. It doesn't cause any regression on EDB9302.

Reviewed-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Tested-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>

> ---
> =C2=A0drivers/dma/ep93xx_dma.c | 19 +++++--------------
> =C2=A01 file changed, 5 insertions(+), 14 deletions(-)
>=20
> diff --git a/drivers/dma/ep93xx_dma.c b/drivers/dma/ep93xx_dma.c
> index 8a0b66a7d886..dc11cf740edf 100644
> --- a/drivers/dma/ep93xx_dma.c
> +++ b/drivers/dma/ep93xx_dma.c
> @@ -1539,28 +1539,19 @@ static int ep93xx_dma_probe(struct platform_devic=
e *pdev)
> =C2=A0=09=09edma->hw_interrupt =3D m2p_hw_interrupt;
> =C2=A0=09}
> =C2=A0
> -=09ret =3D dma_async_device_register(dma_dev);
> +=09ret =3D dmaenginem_async_device_register(dma_dev);
> =C2=A0=09if (ret)
> =C2=A0=09=09return ret;
> =C2=A0
> -=09if (edma->m2m) {
> -=09=09ret =3D of_dma_controller_register(pdev->dev.of_node, ep93xx_m2m_d=
ma_of_xlate,
> -=09=09=09=09=09=09 edma);
> -=09} else {
> -=09=09ret =3D of_dma_controller_register(pdev->dev.of_node, ep93xx_m2p_d=
ma_of_xlate,
> -=09=09=09=09=09=09 edma);
> -=09}
> +=09ret =3D devm_of_dma_controller_register(&pdev->dev, pdev->dev.of_node=
,
> +=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 edma->m2m ? ep93xx_m2m_dma=
_of_xlate :
> +=09=09=09=09=09=09=09=C2=A0 ep93xx_m2p_dma_of_xlate, edma);
> =C2=A0=09if (ret)
> -=09=09goto err_dma_unregister;
> +=09=09return ret;
> =C2=A0
> =C2=A0=09dev_info(dma_dev->dev, "EP93xx M2%s DMA ready\n", edma->m2m ? "M=
" : "P");
> =C2=A0
> =C2=A0=09return 0;
> -
> -err_dma_unregister:
> -=09dma_async_device_unregister(dma_dev);
> -
> -=09return ret;
> =C2=A0}
> =C2=A0
> =C2=A0static const struct ep93xx_edma_data edma_m2p =3D {
>=20
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
