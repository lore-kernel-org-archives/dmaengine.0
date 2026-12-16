Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449483;
	b=VUkRfsGwOUfgHuZDFGKFzhoyEDzn/zJanizhkRjbFORrHts7ZwuYPYK6Sc3MJo4gLFDO
	 RSstVXfs0XKIDkthkPuWgD/X3cOaO++jY7X61Sq0hm4v4VkNncpX/+d7pJfGEW+F1whg/
	 3hkoSUAOvYE/dalL5QpZVDzyDo7GM+wOb0F8FvGeUSdcX+As2yVZtDnvg6878toBhXnV8
	 wtXwRVRNfF21DkYrJ4YmZnwX8Xy0PweNsZRR9u99fRj/LlnCy1EcF160ySOHykRTPDKr7
	 KNbPkaEJsSgXKjfYiaD+lDOTQVZwmdCdx4h2eUPafObYlCPEZuYfcR1ckYC7coZmYdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449483;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rnen5Q2/bFDnhiyXAvm9BbNpqc/cy7Ah67p8EB5teSE=;
	b=LuG7SFSi0cC9DHjxkfxRnxKPcXd2pDgMlgKZ0z21HI0GIHS9Frd8tu+MIbxzp464waGi
	 6YjjVVQ0KSNDG7qdsH31BkHz9pKmH291XY5j6GRdTOj9rXUfM7rR3Ga9Daf3KAtzOryxm
	 X8hG3wLH3HaCWFH3hP4h/xzXfcYD4/+IuEIh+bkw9pnwZYTLhsuXjbPKz4S+NnidJg6T3
	 tD8AuTNaxK7NKUjygsGH3UbwZe72+m5GsowzLvjVoPM0UVhmW6le83zfS8VUkn+IMnPzr
	 UC+tOh5c5lCCwp9rRSA0lOVb/VBJX0QcaXnCJPCHqdjEx1HFb0N4qCY72NDsDN1kZUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uMJieGBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010012.outbound.protection.outlook.com [52.101.84.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045D8606A31D;
	Wed, 16 Dec 2026 19:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uMJieGBw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cBKGY/n5zkLVTMfAt/bXu5qGNX/t3ZdQVk2oD9hUGJXDnz8HC3SpuVfSqyc3HjBjW34nwJBLkjylKpn1KTfX9ZVNjxTBHVQ4ftQG/Ar9p8Pj2Y/WIduWd65Q1w/YvwGon8sWU05lszhh4jdWUVeK8rVsgELYHrUtcEjdUdL9b048afLvKGhpI4q+sBiGQaqMRSHCef3gYXBAZ8oQY25JAkdcYVh0/mFvK9hSM1WqGUccFyKP36NQ3emTF+Z5GauYN8sloblH60K6ohzU+4IcblSxr70lEH/PZetFz9Ncz+DlTXmoJN9mbisWzIxdt7lu5Gsv3nj+OPBux6LZYLCb8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rnen5Q2/bFDnhiyXAvm9BbNpqc/cy7Ah67p8EB5teSE=;
 b=FPQM+caT1cbaj2ZRhOHeGiljH5qorLH/d5i7JBRpt6Vag0B8o2lN3dwKrGmwbVT9w+TyjG8U/CfmeZepSLK/RSBXLN7Q1dRWXOwu7es32Hn1IraiBG8AyQ9y7Wc0MyBZhcMeHZF9+bbHGatZbGmtX9w2aGK5ehl/gG6xfYv8KhXGhQR0EMuEd6a6DI9/HaqYVhxXqcG1JQw67c8nSe2TJMYYxX+g+VoYq56EQJgVkzeFQ/tlDYEzy5enRkV6MJ5fWjR9SEJEOKS+SiMICA9a7hjV3nbhsXgV21LAZKE7cjxZ5h8iTYduDuwRKejULdbDo1yWoT/uuo+0ZYDXit4BAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rnen5Q2/bFDnhiyXAvm9BbNpqc/cy7Ah67p8EB5teSE=;
 b=uMJieGBwwjYzTJKaqpW5cCNjC9oEDxe513Xal//JgHfd3UZHW/UTtnteMN7ngjDSaRrG4451CLys8Hpg56Dwj+jXKgpA4bx/iac0OesXlo5/wbelOHI2x3SQMe41aggqw+4d76Wwx+EqWT7CBE7uKEZMspuznkQtGGPgqx9j7BcDUORjNjkejT851swdLJx3vNy+AA5HVbGioES41CneEr0LaUofoWKu+HcgFk8GRV6gPGzREsXoPCpZHviJ6kba+8y5I4stsFV+lJYYGkl8ke0dwePMnFUA+UtkY/yJ6rU/WfA8mESWJ3+Z27Yk3D1dFaRPgw3P5F7CUCzAqaaIJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB8032.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:31:20 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:31:20 +0000
Date: Wed, 16 Dec 2026 13:31:13 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>,
	Maxime Ripard <mripard@kernel.org>,
	Jens Kuske <jenskuske@gmail.com>,
	Jean-Francois Moine <moinejf@free.fr>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Chengfeng Ye <cyeaa@connect.ust.hk>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 14/16] dmaengine: sun6i: bound allocator locking to
 one physical channel
Message-ID: <ayLnAYOrTBqr4ufN@SMW015318>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-14-71b695390a7b@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-14-71b695390a7b@gmail.com>
X-ClientProxiedBy: CPH2EPF0000012C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::606) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB8032:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8f56935a-bd21-4510-aca9-9162f03030eb
request-id: 709a2956-5934-43ab-a8f1-08df5bab2924
X-MS-Office365-Filtering-Correlation-Id: 709a2956-5934-43ab-a8f1-08df5bab2924
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|7416014|19092799006|10067099003|261021123027099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003|261028144727099003|261022105027099003|261026121527099003|261102123227099003|11063799006|4143699003|56012099006|18002099003|22082099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	UMyrWy6zNxmVHSwKiK6HrkhA+ZNKjHJb46oLo2hiJkl9jrV0CqDwTZTvb/DBo7nJEYsJsXpr03HXg0rPpx861bFFSc2bVL9GF9W6Pqo/d7Mnu+COUlvRmvoTVCMNl2brjLVNaNkLcJ5gfsd09EvWZDtF1cZeKfb+UdLDqVB8MECCg1r9ak1pgltj2CUh90gsQ/GmJtTA2x/FSszWo023UvxqvQQzL0n9OjgfAEpA/GvnCBpHVzpEssIWteAEuZ0J/sltTXqcJcP+ekbV+XrCqy+WJ6kSEsq71RZ74QADeaQdcQPLE78xeOt+e4ifa/Wx4SHu6zYgz0U9jBVEP9DsE4QzUY1m/YtyxCjtpV8g/TNP+XA1n6mHyB93SsJHz8eVnyPnrnKnDQWApp+FiEOBY06LLfMewXBAhBoufbKTD3+0T67aJZcwyi8KLg63dhIZL13aZLZd0yBCkQFem+LlVx/ugTKeCpNrZHquEB4msqZL2xlDWH8kVQHjWkb74POW4YLpPR79PoGDDQ6DtlO03amKMGoEQpYklW3zzosUnfb7ZeXkH/mySD9VQxTE9FPt5LOY+Hj5AX5SEX6dDpd0+4iFuJY6foqR2AiGcoQIrEJ8l9wkq3m7FqwiIPb4UJ4DlKkmagmrzQljpHorRs1pE88OvTed6CbajmDZJztuAJMV96fCdFWt0CShIGn5dMYf+Mht9Fo98nicYIdKkp525s04H9qZfUp55UDLJe5ye14=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(7416014)(19092799006)(10067099003)(261021123027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003)(261028144727099003)(261022105027099003)(261026121527099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nn62puLlsmm3S/1XTsQj/6gdo+2tOtxibnGQQYZF5VeMq1KVnUtYu4BnvX+P?=
 =?us-ascii?Q?WKL+IH7VNJ88XnqDGjow6cLrUFmGEQ9QbiDc4QnzisRWV8EI5+Ph4x43Nhfv?=
 =?us-ascii?Q?26AQeAo7gKsUs12IUMBr/x7Cnr9sb01eFBdnt6TukkJjYkwSLgByDlWgJnib?=
 =?us-ascii?Q?Lxe8/BrfqJybthBhgmVBG74YMJOaSkXFtyWPuH999qJZSxrET/+t/mjiDvTQ?=
 =?us-ascii?Q?N0Mdtu/Hd38CCy9TLaFPFDmqUL5uUtDPG2+OxAUaUKk4SIbZfh/2U75Z3whI?=
 =?us-ascii?Q?v/A4+JH8I0hwJIwomSPf0ebIfAww6kdLEBTK3qmIU9/w2/wEtKIqPBH/3pyb?=
 =?us-ascii?Q?j67XryQ2thJ0e22MFrzZGx7BgATdg43OTafPhdnCSpuzSE3rGDIMDfaYuNlE?=
 =?us-ascii?Q?ReSgkgWQI1hYjzAGEaU02y0QPpVCeo29dak3rmwB1IAfu9dBjF9B/hKfIJWL?=
 =?us-ascii?Q?lV9iD/aEhWzgmttUPhYXLlIuUvMerNNBMs7Bc5yWHh8AfWK1xsSpZXkfIbz1?=
 =?us-ascii?Q?B5/F5otqZ/RnY7KNk61zDWEHc+nu+ZLUyI0YOSI2f8KK/rNFOOgaW/rhjlZD?=
 =?us-ascii?Q?g8Fy2ohSmUNqGeOsAI3lFs5hUDn4PY7pgPQL9tnnShqGLml7YtrMF1CTuUtC?=
 =?us-ascii?Q?aRZEVf6UYyFTjn03ZQGK9fof24oqTeM9npIH6IddSGg7NUJ1xsAj3wlUo+TB?=
 =?us-ascii?Q?82fjUv9ValQDtkPmDs4jWpZ3xWtaC4zdFUEjYy0mBTfnOer2NvcjX3Wn/nQh?=
 =?us-ascii?Q?wdOXIkoDoXKg2xt5xDETGeqb2RRgyso/w93vCQRVvNHszKuPOsUT2Om0J5UF?=
 =?us-ascii?Q?z2p/rozYccKWHokFd042mkwZiJsFmrfSm1A5+FX7rygOrMus7aqu9zAGzOU/?=
 =?us-ascii?Q?1uqzdz2o4bZ6ACS8/nISFLqEsm1V18DIE/2vKex5xClkxkQzYezidG7hbyj4?=
 =?us-ascii?Q?gnbtw5YyuzTxEZNpyXt1iGRD5QteqwDWPXg1+DEOM59E4bXOPLw0jzt3uT5O?=
 =?us-ascii?Q?vLpwrlg5YXTBBCilVot91jIi6fnbyu3su7hL6ZgI/HNFmNlcR+ewQfHoEjBv?=
 =?us-ascii?Q?2KNkdhnUH7OQlEejPrbtqLsEIAaFKyAUSy2dapJWW08s0QLzeikorZmuAHf8?=
 =?us-ascii?Q?HOYO+6wnTGhpcMdUFY0l9ZP0c5oNgUREBMNdDNpcUTsjcHLGnwVFcV8DEfqP?=
 =?us-ascii?Q?HRKlWpMGx8BBDfrq71iUofJuWGyPH6RP4IhcjkV4JecxTPyDJtASAEcFBSXU?=
 =?us-ascii?Q?UQN8b1NiAqOX+kUssTMRLuVXf8l0zivv22VbntJvew9yXOBsSS8vzzzT/GD5?=
 =?us-ascii?Q?z51CLkhP+ldb3uO9+0oAoSHku8DGD1NdesefvTffCNQyUeYFbNTi4g5P4J7K?=
 =?us-ascii?Q?rnJT95B6gSgalHvjOyb6hHjyLLTBshZLIK/W+9GCUB26w4uFfVKyLm8io5q0?=
 =?us-ascii?Q?9zdMtT6K91MigmoKcFVcgi721hNkrFi3dyTgxvg0lvkxkYH5peW7SHDjGFiW?=
 =?us-ascii?Q?M1T1fugI0xeCI4T61rJK2hAcS4HquHk31vDrUFlMvL5/oovfvbX8Qi/AmNj/?=
 =?us-ascii?Q?v49X2zjmel3a2fzIst0acLEZFGqnbGbDbco27KFt1stvavU0o9Ws+U9+gWai?=
 =?us-ascii?Q?TIVNQX/rvdJb0eaGmuJG6e80ZBucLmH6V65eTdrg3s+oBNGxhDubW+MGk1a0?=
 =?us-ascii?Q?lGPbHkAGos/61ou2CvESabczlKWLwwndZ9bWxNIbRHRsTEKKArtj6f9MKhmp?=
 =?us-ascii?Q?JaLOBvahw5kzgrOur7oEz4c6oe5tG1ibpqkaIrTnt+oQ2v9BaoyN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 709a2956-5934-43ab-a8f1-08df5bab2924
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:31:19.9797
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eetQy4x73MUKWrh4EC7YYL5T6KSdAb3yl+ZpQOKyuyaEmEcdq69EffNW5TG9BrdkG8Wpm0O1OgkB2oaTjW4W8DakhVU9bbiw9Bt4oWvcQZuLzNx8gwitYqsZQSONARS3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB8032

On Tue, Dec 15, 2026 at 05:03:13PM -0700, James Hilliard wrote:
> While the allocator scans all virtual channels and programs transfers
> under the device lock, unrelated interrupts cannot be acknowledged.
> An A31 has 53 virtual channels but only 16 physical channels.
>
> Visit each physical channel once and drop the lock between channels.
> Skip active transfers. For an idle channel, try the current owner's
> next transfer before assigning the channel to the first waiter. Keep
> the lock across that decision and descriptor programming.
>
> Only finite completions need the allocator. A cyclic period interrupt
> leaves its physical channel busy and only needs the callback tasklet.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/sun6i-dma.c | 94 +++++++++++++++++++++++--------------------------
>  1 file changed, 45 insertions(+), 49 deletions(-)
>
> diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> index 863dbe93a211..97697f9e613d 100644
> --- a/drivers/dma/sun6i-dma.c
> +++ b/drivers/dma/sun6i-dma.c
> @@ -534,67 +534,60 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
>  		tasklet_schedule(&sdev->task);
>  }
>
> -static void sun6i_dma_tasklet(struct tasklet_struct *t)
> +static void sun6i_dma_service_pchan(struct sun6i_dma_dev *sdev,
> +				    struct sun6i_pchan *pchan)
>  {
> -	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
> -	struct sun6i_vchan *vchan;
> -	struct sun6i_pchan *pchan;
> -	unsigned int pchan_idx;
> +	struct sun6i_vchan *vchan = pchan->vchan;
>
> -	spin_lock_irq(&sdev->lock);
> -	if (sdev->tasklet_shutdown) {
> -		spin_unlock_irq(&sdev->lock);
> +	lockdep_assert_held(&sdev->lock);
> +
> +	if (pchan->desc)
>  		return;
> -	}
>
> -	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
> +	/* Give the current owner first chance to start another transfer. */
> +	if (vchan) {
>  		spin_lock(&vchan->vc.lock);
> -
> -		pchan = vchan->phy;
> -
> -		if (pchan && !pchan->desc) {
> -			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
> -				/*
> -				 * No current txd associated with this channel
> -				 */
> -				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
> -					pchan->idx);
> -
> -				/* The next owner must not inherit a pause request. */
> -				if (vchan->paused)
> -					writel(DMA_CHAN_PAUSE_RESUME,
> -					       pchan->base + DMA_CHAN_PAUSE);
> -
> -				/* Mark this channel free */
> -				vchan->phy = NULL;
> -				pchan->vchan = NULL;
> -			}
> +		if (!vchan->paused && !sun6i_dma_start_desc(vchan)) {
> +			spin_unlock(&vchan->vc.lock);
> +			return;
>  		}
> +
> +		if (vchan->paused)
> +			writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
> +		dev_dbg(sdev->slave.dev, "pchan %u: free\n", pchan->idx);
> +		vchan->phy = NULL;
> +		pchan->vchan = NULL;
>  		spin_unlock(&vchan->vc.lock);
>  	}
>
> -	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
> -		pchan = &sdev->pchans[pchan_idx];
> -
> -		if (pchan->vchan || list_empty(&sdev->pending))
> -			continue;
> +	if (list_empty(&sdev->pending))
> +		return;
>
> -		vchan = list_first_entry(&sdev->pending,
> -					 struct sun6i_vchan, node);
> -		spin_lock(&vchan->vc.lock);
> +	vchan = list_first_entry(&sdev->pending, struct sun6i_vchan, node);
> +	spin_lock(&vchan->vc.lock);
> +	list_del_init(&vchan->node);
> +	pchan->vchan = vchan;
> +	vchan->phy = pchan;
> +	dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
> +		pchan->idx, &vchan->vc);
> +	sun6i_dma_start_desc(vchan);
> +	spin_unlock(&vchan->vc.lock);
> +}
>
> -		/* Remove from pending channels */
> -		list_del_init(&vchan->node);
> +static void sun6i_dma_tasklet(struct tasklet_struct *t)
> +{
> +	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
> +	unsigned int i;
>
> -		/* Mark this channel allocated */
> -		pchan->vchan = vchan;
> -		vchan->phy = pchan;
> -		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
> -			pchan->idx, &vchan->vc);
> -		sun6i_dma_start_desc(vchan);
> -		spin_unlock(&vchan->vc.lock);
> +	for (i = 0; i < sdev->num_pchans; i++) {
> +		spin_lock_irq(&sdev->lock);
> +		if (sdev->tasklet_shutdown) {
> +			spin_unlock_irq(&sdev->lock);
> +			return;
> +		}
> +		sun6i_dma_service_pchan(sdev, &sdev->pchans[i]);
> +		spin_unlock_irq(&sdev->lock);
>  	}
> -	spin_unlock_irq(&sdev->lock);
>  }
>
>  static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
> @@ -605,6 +598,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
>  	struct sun6i_pchan *pchan;
>  	struct sun6i_desc *desc;
>  	unsigned long flags;
> +	bool completed = false;
>  	int i, j, ret = IRQ_NONE;
>  	u32 status;
>
> @@ -632,6 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
>  					/* Completion transfers ownership to virt-dma. */
>  					pchan->desc = NULL;
>  					vchan_cookie_complete(&desc->vd);
> +					completed = true;
>  				}
>  				spin_unlock(&vchan->vc.lock);
>  			}
> @@ -639,9 +634,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
>  			status = status >> DMA_IRQ_CHAN_WIDTH;
>  		}
>
> -		sun6i_dma_schedule(sdev);
>  		ret = IRQ_HANDLED;
>  	}
> +	if (completed)
> +		sun6i_dma_schedule(sdev);
>  	spin_unlock_irqrestore(&sdev->lock, flags);
>
>  	return ret;
>
> --
> 2.53.0
>
