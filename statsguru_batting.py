import argparse
import pandas as pd

def extract_from_statsguru(inp, out):
    df = pd.read_csv(inp, sep='\t')
    df = df[df['Runs'] != 'DNB']
    df = df[df['Runs'] != 'TDNB']
    df = df[df['Runs'] != 'absent']
    print(df)
    print(df['Runs'])
    #df['Runs'] = df['Runs'].apply(lambda x: int(str(x)[:-1]) if str(x).endswith('*') else int(x))
    df['Runs'] = df['Runs'].apply(
        lambda x: int(str(x)[:-1]) if isinstance(x, str) and x.endswith('*') else int(x)
    )
    
    print(df)
    print(df.columns)
    print(len(list(set(list(df['Unnamed: 13'])))))
    print(list(set(list(df['Dismissal']))))
    print(df[df['Dismissal'] == '-'])
    total_runs = df['Runs'].sum()
    total_innings = len(df['Runs'])
    total_not_out = len(df[df['Dismissal'].isin(['not out', 'retired notout'])])
    average = total_runs/(total_innings - total_not_out)
    print(f'Total Runs: {total_runs}, innings/notout: {total_innings}/{total_not_out}, average: {average}')
    
    df_out = df[['Runs', 'Dismissal']]
    df_out.to_csv(out, index=False, header=True)

def parse_args():
    parser = argparse.ArgumentParser()
    parser.add_argument('input_file', help='Input file extracted from StatsGuru')
    parser.add_argument('output_file', help='Output csv filename')
    return parser.parse_args()

if __name__ == '__main__':
    args = parse_args()
    extract_from_statsguru(args.input_file, args.output_file)
