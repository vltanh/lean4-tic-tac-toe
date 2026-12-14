function diffLines(oldRaw,newRaw){
 const a=oldRaw.split("\n"),b=newRaw.split("\n"),m=a.length,n=b.length,cols=n+1,dp=new Uint32Array((m+1)*cols);
 for(let i=m-1;i>=0;i--)for(let j=n-1;j>=0;j--)dp[i*cols+j]=a[i]===b[j]?1+dp[(i+1)*cols+j+1]:Math.max(dp[(i+1)*cols+j],dp[i*cols+j+1]);
 let i=0,j=0;const out=[];
 while(i<m||j<n){if(i<m&&j<n&&a[i]===b[j]){i++;j++;continue;}const at=i,aa=[],bb=[];
 while(i<m||j<n){if(i<m&&j<n&&a[i]===b[j])break;if(j===n||(i<m&&dp[(i+1)*cols+j]>=dp[i*cols+j+1]))aa.push(a[i++]);else bb.push(b[j++]);}
 out.push({old_line:at+1,old_lines:aa,new_lines:bb});}
 return out;
}